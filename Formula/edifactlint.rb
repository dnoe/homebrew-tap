class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.1/edifactlint_0.2.1_darwin_arm64.tar.gz"
      sha256 "b1ecfe04a8b2f37b35e4c03edf206d1dd87611ea2dd9e3035c36cb13d67af2e2"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.1/edifactlint_0.2.1_darwin_amd64.tar.gz"
      sha256 "997563843c1d86a9cfcc208283705409c9674ed80be0955cdb4cddec4ba4f98c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.1/edifactlint_0.2.1_linux_arm64.tar.gz"
      sha256 "ee69ac43b3d2b109ba23a320dca9605435828d6e8e0d72dc76f20a3898a51b01"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.1/edifactlint_0.2.1_linux_amd64.tar.gz"
      sha256 "40cdb715ca716fd1d24f961f66b44a1de244e8e938ec5bb9a4da71170343d8f4"
    end
  end

  def install
    bin.install "edifactlint"
    bin.install "edifactconform"
  end

  test do
    assert_match "edifactlint", shell_output("#{bin}/edifactlint --version")
  end
end
