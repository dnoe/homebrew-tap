class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.6/ledeslint_0.1.6_darwin_arm64.tar.gz"
      sha256 "0d0597db28cb1e12c43ffc4fae8d79ea5dcd6b335772e2f3e93ec558feca9b66"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.6/ledeslint_0.1.6_darwin_amd64.tar.gz"
      sha256 "343fe70d32e1495da6ca14cc18431f360f48a42dfbf1d8486740e8f86ae28fea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.6/ledeslint_0.1.6_linux_arm64.tar.gz"
      sha256 "4fa5e245df6b4eacf2d3db86558d710c5f0aa0dcd19c37976c719ae405dddb98"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.6/ledeslint_0.1.6_linux_amd64.tar.gz"
      sha256 "48a9a17872b3803dc2a7c2336ccb9bb3dad14000e6a7026cca0aa9695be99f25"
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
