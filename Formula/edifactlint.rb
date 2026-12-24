class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.4/edifactlint_0.2.4_darwin_arm64.tar.gz"
      sha256 "84ca3e9bb9045752f77660a6e07108d8cc578368ab3fa356e69c3a0467add22d"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.4/edifactlint_0.2.4_darwin_amd64.tar.gz"
      sha256 "0c0e3e3b8bbb2475a3fb25323b4353d8593af1e4f2b648221e0b1510b6d47142"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.4/edifactlint_0.2.4_linux_arm64.tar.gz"
      sha256 "51eaa8d14ba1a2f5205958993377c80abcdf44d887cc1b368ea46ce200e91c31"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.4/edifactlint_0.2.4_linux_amd64.tar.gz"
      sha256 "0880cbc01358fae63c91ddecf586e53519fc4c6dc85ad7bf088e8d70a3dd89be"
    end
  end

  def install
    bin.install "edifactlint"
    bin.install "edifactconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edifactlint --version")
    assert_match version.to_s, shell_output("#{bin}/edifactconform --version")
  end
end
