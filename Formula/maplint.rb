class Maplint < Formula
  desc "Offline mapping spec linter, exact-decimal evaluator & MCP server for MapHook"
  homepage "https://maphook.dev"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.4/maplint_0.1.4_darwin_arm64.tar.gz"
      sha256 "6b49cf14e4a45b5e8374116d23492713198fbce997e7dd1924c9918adc7a8d4c"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.4/maplint_0.1.4_darwin_amd64.tar.gz"
      sha256 "6d1e3bde79ab4ee204151e087c6a553f232bb7a3bcfaf9a26aff4d71b1d07548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.4/maplint_0.1.4_linux_arm64.tar.gz"
      sha256 "b0e5f15b39cb4ccc45898df312f850303f37b947ecd3206c366f5d0fcc023a26"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.4/maplint_0.1.4_linux_amd64.tar.gz"
      sha256 "a57f436795c4cefc755caaa6247c017732b151ff07df5c7e734d20766209088a"
    end
  end

  def install
    bin.install "maplint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maplint --version")
  end
end
