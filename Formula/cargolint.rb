class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.15/cargolint_0.1.15_darwin_arm64.tar.gz"
      sha256 "508df76e37bf149d76c0ef82f460321d7abf3f6ccebca6342926fc081ba78235"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.15/cargolint_0.1.15_darwin_amd64.tar.gz"
      sha256 "6a1c1074a68e76030a9938d728aaa5b1ed7f755c2046c34189c056b3fdeadfdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.15/cargolint_0.1.15_linux_arm64.tar.gz"
      sha256 "5480290ff71e88986f4f1d3e22f76ca7362b99d5451c6f4db2d46fe5b8c7e5a2"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.15/cargolint_0.1.15_linux_amd64.tar.gz"
      sha256 "777f6e206d8cf6be7be0fcc5e5836f358eb088ea67ad9f64e42aef57533f981f"
    end
  end

  def install
    bin.install "cargolint"
    bin.install "cargoconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargolint --version")
    assert_match version.to_s, shell_output("#{bin}/cargoconform --version")
  end
end
