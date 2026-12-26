class Maplint < Formula
  desc "Offline mapping spec linter, exact-decimal evaluator & MCP server for MapHook"
  homepage "https://maphook.dev"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.7/maplint_0.1.7_darwin_arm64.tar.gz"
      sha256 "a330bf1efd7f70abbf097c7cf42a26b23e84acb48a5fbc9fd70b7aac53d4d2aa"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.7/maplint_0.1.7_darwin_amd64.tar.gz"
      sha256 "5adbafb945e0b3c94b06137f235aa2b2ce3ac1e4eb1bfe2606ccf61570e63b6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.7/maplint_0.1.7_linux_arm64.tar.gz"
      sha256 "d4c71216712ab8c4d5ae6162674bdff1e9102bc1350d43d249a6b5b79a5d5c45"
    end
    on_intel do
      url "https://github.com/dnoe/maplint/releases/download/v0.1.7/maplint_0.1.7_linux_amd64.tar.gz"
      sha256 "45193384a7102b460752711380277c6185e36546ea4f3b96b415110923f08c42"
    end
  end

  def install
    bin.install "maplint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maplint --version")
  end
end
