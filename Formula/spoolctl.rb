class Spoolctl < Formula
  desc "Encrypted webhook spool pull agent, DLQ CLI, offline verifier & MCP server for SpoolHook"
  homepage "https://spoolhook.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.0/spoolctl_0.2.0_darwin_arm64.tar.gz"
      sha256 "1d101857978a095944f7038c4c6c8a79d09514e369532fc17f9a9766fd5a2c06"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.0/spoolctl_0.2.0_darwin_amd64.tar.gz"
      sha256 "b441125de60829ea6ef4ab5b5cf41c1e67d4c6b2b77fbd1f92fae65e342537c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.0/spoolctl_0.2.0_linux_arm64.tar.gz"
      sha256 "59509ffe66b067b08b64ee1dae363706be021129aaf5dde06345cf9e6f4c4ad2"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.0/spoolctl_0.2.0_linux_amd64.tar.gz"
      sha256 "9d77a05d312dd10e680d81f8348d740d2f97f531029807dd7f8b68eb8ec6575d"
    end
  end

  def install
    bin.install "spoolctl"
  end

  test do
    assert_match "spoolctl", shell_output("#{bin}/spoolctl --version")
  end
end
