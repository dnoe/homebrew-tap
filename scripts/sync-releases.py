#!/usr/bin/env python3
"""Sync Homebrew formulas in Formula/*.rb to the latest GitHub Releases."""

from __future__ import annotations

import argparse
import glob
import hashlib
import json
import os
import re
import sys
import urllib.request
from pathlib import Path

PLATFORM_KEYS = (
    ("macos", "arm", "darwin_arm64.tar.gz"),
    ("macos", "intel", "darwin_amd64.tar.gz"),
    ("linux", "arm", "linux_arm64.tar.gz"),
    ("linux", "intel", "linux_amd64.tar.gz"),
)


def _github_headers() -> dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "dnoe-homebrew-tap-sync",
    }
    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return headers


def _fetch_json(url: str) -> dict:
    req = urllib.request.Request(url, headers=_github_headers())
    with urllib.request.urlopen(req, timeout=20) as resp:
        return json.loads(resp.read())


def _parse_checksum_asset(url: str) -> dict[str, str]:
    req = urllib.request.Request(url, headers=_github_headers())
    with urllib.request.urlopen(req, timeout=20) as resp:
        text = resp.read().decode("utf-8", errors="replace")
    out: dict[str, str] = {}
    for line in text.splitlines():
        parts = line.strip().split()
        if len(parts) >= 2 and re.fullmatch(r"[0-9a-fA-F]{64}", parts[0]):
            out[parts[-1].lstrip("*")] = parts[0].lower()
    return out


def _sha256_for_asset(asset: dict, checksums: dict[str, str]) -> str:
    digest = asset.get("digest") or ""
    if digest.startswith("sha256:"):
        sha = digest.split(":", 1)[1].lower()
        if re.fullmatch(r"[0-9a-f]{64}", sha):
            return sha
    name = asset["name"]
    if name in checksums:
        return checksums[name]
    req = urllib.request.Request(asset["browser_download_url"], headers=_github_headers())
    with urllib.request.urlopen(req, timeout=60) as resp:
        return hashlib.sha256(resp.read()).hexdigest()


def _release_checksums(release: dict) -> dict[str, str]:
    for asset in release.get("assets", []):
        low = asset["name"].lower()
        if "checksum" in low or "sha256sum" in low:
            return _parse_checksum_asset(asset["browser_download_url"])
    return {}


def sync_formula(path: Path, dry_run: bool) -> tuple[str, str, str] | None:
    text = path.read_text()
    repo_match = re.search(r"https://github\.com/([^/]+/[^/]+)/releases/download/", text)
    ver_match = re.search(r'version "([^"]+)"', text)
    if not repo_match or not ver_match:
        raise RuntimeError(f"Could not parse repo/version in {path}")

    repo = repo_match.group(1)
    cur_ver = ver_match.group(1)
    release = _fetch_json(f"https://api.github.com/repos/{repo}/releases/latest")
    tag = release["tag_name"]
    latest_ver = tag.lstrip("v")
    if cur_ver == latest_ver:
        return None

    assets = {a["name"]: a for a in release.get("assets", [])}
    checksums = _release_checksums(release)
    updated = re.sub(r'version "[^"]+"', f'version "{latest_ver}"', text, count=1)

    for os_name, arch_name, suffix in PLATFORM_KEYS:
        asset_name = next((name for name in assets if name.endswith(suffix)), None)
        if not asset_name:
            raise RuntimeError(f"Missing {suffix} asset in {repo}@{tag}")
        sha = _sha256_for_asset(assets[asset_name], checksums)
        dl_url = f"https://github.com/{repo}/releases/download/{tag}/{asset_name}"
        pattern = (
            rf'(on_{os_name} do\b.*?on_{arch_name} do\s+url ")([^"]+)("\s+sha256 ")([0-9a-f]+)(")'
        )
        updated, count = re.subn(
            pattern,
            rf"\g<1>{dl_url}\g<3>{sha}\g<5>",
            updated,
            count=1,
            flags=re.S,
        )
        if count != 1:
            raise RuntimeError(f"Failed to update {os_name}/{arch_name} block in {path}")

    if not dry_run:
        path.write_text(updated)
    return (path.stem, cur_ver, latest_ver)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Report drift without writing files")
    parser.add_argument(
        "--formula-dir",
        type=Path,
        default=Path(__file__).resolve().parent.parent / "Formula",
        help="Path to Formula directory",
    )
    args = parser.parse_args()

    changes: list[tuple[str, str, str]] = []
    for raw_path in sorted(glob.glob(str(args.formula_dir / "*.rb"))):
        res = sync_formula(Path(raw_path), dry_run=args.dry_run)
        if res:
            name, old, new = res
            changes.append(res)
            prefix = "WOULD UPDATE" if args.dry_run else "UPDATED"
            print(f"{prefix} {name}: {old} -> {new}")

    if not changes:
        print("All formulas are up to date.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
