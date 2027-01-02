class Raillint < Formula
  desc "Rail CLM / AEI / EVN / X12 214/404 / EU TEL TSI validator, demurrage calculator & MCP server"
  homepage "https://railhook.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/raillint/releases/download/v0.1.3/raillint_0.1.3_darwin_arm64.tar.gz"
      sha256 "43f2f30b1aee053dbd16e66b6568ce4863dd61799e51e72c0f8606f6ac653c0a"
    end
    on_intel do
      url "https://github.com/dnoe/raillint/releases/download/v0.1.3/raillint_0.1.3_darwin_amd64.tar.gz"
      sha256 "f85c6175b098464f0c872262582ec3f00ea53d65d6543f368cc860e200d0ffab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/raillint/releases/download/v0.1.3/raillint_0.1.3_linux_arm64.tar.gz"
      sha256 "5fbdaac39a2a36aa16a51dadd6ffbd5d5e34ae1a25ea3499024891c58e92444e"
    end
    on_intel do
      url "https://github.com/dnoe/raillint/releases/download/v0.1.3/raillint_0.1.3_linux_amd64.tar.gz"
      sha256 "82a429abaacce12ca9d6f70fea897313ddf07039dc70f6b0beae236189c939bd"
    end
  end

  def install
    bin.install "raillint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/raillint --version")
  end
end
