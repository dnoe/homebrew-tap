class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.9/ledeslint_0.1.9_darwin_arm64.tar.gz"
      sha256 "841c4e585a653b0496fc3251b031e8179ac34d0aa45bf9d97741d3c5b1caf3fe"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.9/ledeslint_0.1.9_darwin_amd64.tar.gz"
      sha256 "9fe545163a6e8b535b83884ac9ea360b643821475643bbd0021f086319a1176c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.9/ledeslint_0.1.9_linux_arm64.tar.gz"
      sha256 "93e6bea5e80475c7a7655c44ab0324d4c96dbeb3d419b5ea37996f4c6e399e78"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.9/ledeslint_0.1.9_linux_amd64.tar.gz"
      sha256 "6bf0b60f48f5e1a1681819d88f38f6ef603cfd6aae645d8662e36111fe8a0f29"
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
