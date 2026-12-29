class Maplint < Formula
  desc "Offline mapping spec linter, exact-decimal evaluator & MCP server for MapHook"
  homepage "https://maphook.dev"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.9/maplint_0.1.9_darwin_arm64.tar.gz"
      sha256 "3b24d91fc45ded9136f2db61d225dd57e38239625777df9f6f6073f7ba7b2bf9"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.9/maplint_0.1.9_darwin_amd64.tar.gz"
      sha256 "ebed27158c4845a8233894f1a646ac59cb0ab7a2e19badb67c1c679b0f3b7afc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.9/maplint_0.1.9_linux_arm64.tar.gz"
      sha256 "5c6487df9855b04bf1307b754e2c294ee21c523fd193276a537fa3d907c95639"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.9/maplint_0.1.9_linux_amd64.tar.gz"
      sha256 "ceae16baed15c168b23500e887048ccaba61f054f2b38922766595b0cabb333e"
    end
  end

  def install
    bin.install "maplint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maplint --version")
  end
end
