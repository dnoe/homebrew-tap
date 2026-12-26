class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.6/edifactlint_0.2.6_darwin_arm64.tar.gz"
      sha256 "a4d5c5f4051e7845e4f79a00074f36d6415761e2db2dc594025e26f3da7210c7"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.6/edifactlint_0.2.6_darwin_amd64.tar.gz"
      sha256 "f27d4954658ce66386c36423e5eed3808d603a1d26965e39a72cd8a3e9849131"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.6/edifactlint_0.2.6_linux_arm64.tar.gz"
      sha256 "99e7f40c1795c0f7d8ffa3ba0122f203d35dc08244b0bed24d1b1da3d1f179cf"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.6/edifactlint_0.2.6_linux_amd64.tar.gz"
      sha256 "cd873ddf0ddf1baefd9c6ab2eae96d1a5751791422aa4abbbd53870e5f932194"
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
