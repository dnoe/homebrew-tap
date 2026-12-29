class Edifactlint < Formula
  desc "UN/EDIFACT ISO 9735 & EANCOM validator, tree renderer, redactor & MCP server"
  homepage "https://edifacthook.dev"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.7/edifactlint_0.2.7_darwin_arm64.tar.gz"
      sha256 "0c9b81ce9fc7f2680f1e2db6abab6943525a3141264b8e93a9b47266b3643d24"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.7/edifactlint_0.2.7_darwin_amd64.tar.gz"
      sha256 "8fc8b88098ce29de2afce80d29a4ddec25871ad7991a11f9ecf5cc017fa568e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.7/edifactlint_0.2.7_linux_arm64.tar.gz"
      sha256 "413ea3084e02d28bbdeaaf165846ef234c767c37f2d0621fbf9db66ed42c5052"
    end
    on_intel do
      url "https://github.com/dnoe/edifactlint/releases/download/v0.2.7/edifactlint_0.2.7_linux_amd64.tar.gz"
      sha256 "1b2372047193666d39d273caaaf96b44cf46e0c178f4c817c7671446f184ca60"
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
