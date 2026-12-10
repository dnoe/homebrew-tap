class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.2/ledeslint_0.1.2_darwin_arm64.tar.gz"
      sha256 "91d98469e08542350197f2be43dd6b4a9d842300315374efe90882d83a25fb1d"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.2/ledeslint_0.1.2_darwin_amd64.tar.gz"
      sha256 "cccd6324c93879682b334aadda4074ab99fdbfd66a7b9a8ae50b4d9b6559ba45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.2/ledeslint_0.1.2_linux_arm64.tar.gz"
      sha256 "aed765c28d46b30a3732eff284b8c70fb03b30648c963ba90b5b5cba11de661d"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.2/ledeslint_0.1.2_linux_amd64.tar.gz"
      sha256 "8c10b52449a73c8401f7df3c46a143523d2657342b7dad24110a9ae5861aff1b"
    end
  end

  def install
    bin.install "ledeslint"
    bin.install "ledesconform"
  end

  test do
    assert_match "ledeslint", shell_output("#{bin}/ledeslint --version")
  end
end
