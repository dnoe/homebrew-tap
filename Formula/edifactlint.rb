class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.3/edifactlint_0.2.3_darwin_arm64.tar.gz"
      sha256 "fe5911cafd1adcd1dcfa36fc6f7e98b96a2bb549bb9a222ed99c84e5269e5327"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.3/edifactlint_0.2.3_darwin_amd64.tar.gz"
      sha256 "44b0217ce8a77bbbd1d7c72852956bcebdf97ffaeb839fb7f3756138c9ad2fae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.3/edifactlint_0.2.3_linux_arm64.tar.gz"
      sha256 "683fbcf5312eb76a5f6b22db1253e0699de827bcb0bfb09abc600a496cb2cccc"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.3/edifactlint_0.2.3_linux_amd64.tar.gz"
      sha256 "a242cca661406b377e61227568cff4324fb6648aeb83fdee78d66755ed532b6a"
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
