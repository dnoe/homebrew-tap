class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.10/ledeslint_0.1.10_darwin_arm64.tar.gz"
      sha256 "8ae053ba8f2c1498777b29d2bdd2d8c0aa479553e7ecafb733bc1d7adba5c8bf"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.10/ledeslint_0.1.10_darwin_amd64.tar.gz"
      sha256 "8b7ae124f50364064f703239393699b9ac6f5d2c02bfa325a35e2d3e84a0b8bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.10/ledeslint_0.1.10_linux_arm64.tar.gz"
      sha256 "1f60784791b681207a224ce084cc6e5319e260359d44e482c2c185e1451a5dac"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.10/ledeslint_0.1.10_linux_amd64.tar.gz"
      sha256 "1c01f0a2bb0fca8df5100aef117559b80b642da639376e301c649a9944c10f31"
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
