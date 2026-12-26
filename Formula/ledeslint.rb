class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.12/ledeslint_0.1.12_darwin_arm64.tar.gz"
      sha256 "5d9e29d818327f7f51e7118bf2a952b0af1b77b5bab9622cb3a187320939d52f"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.12/ledeslint_0.1.12_darwin_amd64.tar.gz"
      sha256 "4ee268b63960bfb5414f05d37de4eb9598f839af774c402be26b1a3633fcafc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.12/ledeslint_0.1.12_linux_arm64.tar.gz"
      sha256 "b4821e56831630621dc2b2b458ea7054a1045176ced3ca85d708613974aa51c5"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.12/ledeslint_0.1.12_linux_amd64.tar.gz"
      sha256 "4ac0f590b2c7fef38af53190a2109d463cd762262d4f98cb54904bc24f84e8f6"
    end
  end

  def install
    bin.install "ledeslint"
    bin.install "ledesconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ledeslint --version")
    assert_match version.to_s, shell_output("#{bin}/ledesconform --version")
  end
end
