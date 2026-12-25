class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.5/edifactlint_0.2.5_darwin_arm64.tar.gz"
      sha256 "8342475b791753914846926ad4f13fbfba5511f40014584ccb7939b0c60e7722"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.5/edifactlint_0.2.5_darwin_amd64.tar.gz"
      sha256 "27a5671fb5de5c916b4de51e841b3dfe46b59d7a16994f0fdc05ac2aabfc6ed3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.5/edifactlint_0.2.5_linux_arm64.tar.gz"
      sha256 "8de9ceaa02f75e11c6f79e8b1022286d571c933359303005b95cef0f82db6c8b"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.5/edifactlint_0.2.5_linux_amd64.tar.gz"
      sha256 "cff9bdd8e20a6472b5900bfe5ee273009df29add0b6e27e4368814877660dd79"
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
