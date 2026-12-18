class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.9/cargolint_0.1.9_darwin_arm64.tar.gz"
      sha256 "f88f09dffeda7fb2353bd23671972ee2863fb3e7082e11ee7f1f10cc9183901b"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.9/cargolint_0.1.9_darwin_amd64.tar.gz"
      sha256 "0628fa6c3b78e17f2a802a9d7f6b590899536a0056b6e7d8e4fe09c93406e099"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.9/cargolint_0.1.9_linux_arm64.tar.gz"
      sha256 "0524d042ee16e958bf06ae4a1d3530151b7d5b14334ae0f2c5806abc15d06509"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.9/cargolint_0.1.9_linux_amd64.tar.gz"
      sha256 "b4db7d279d07a1b350331b0ad41154563f21168f8ba3b97d84aaa38865b80d88"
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
