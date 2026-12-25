class Maplint < Formula
  desc "Offline mapping spec linter, exact-decimal evaluator & MCP server for MapHook"
  homepage "https://maphook.dev"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.5/maplint_0.1.5_darwin_arm64.tar.gz"
      sha256 "f820d8a760bac81d10824898d1d6a8c550fb059148df160f196b229ab9767a77"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.5/maplint_0.1.5_darwin_amd64.tar.gz"
      sha256 "032bea42d572a39b328ff705cfb1eec35b59a0dbab92b18bec750dbf07084a06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.5/maplint_0.1.5_linux_arm64.tar.gz"
      sha256 "2a773c60a52d43807a04b4a22aea9c8891a38204bf1aa40c6a9592108fbc68e1"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.5/maplint_0.1.5_linux_amd64.tar.gz"
      sha256 "0b14f6dd06269fef5ddf047e9e3e7d0e33015ccdabfb4b0b75aa60299defbf1e"
    end
  end

  def install
    bin.install "maplint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maplint --version")
  end
end
