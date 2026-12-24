class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.8/ledeslint_0.1.8_darwin_arm64.tar.gz"
      sha256 "82bb062ebbb7d5eef7b2aadb5efccd2d6baeb7888a5f7fd8dfbc7e3f20307832"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.8/ledeslint_0.1.8_darwin_amd64.tar.gz"
      sha256 "ad46361eefbd462b917bc6c2fe7edd3ff2c98459fef8bf5334dd1a1d09f75bfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.8/ledeslint_0.1.8_linux_arm64.tar.gz"
      sha256 "40bb0bd49950062b810eb5adee5cb400ae3b5382d007246e8cf1bdbda0331132"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.8/ledeslint_0.1.8_linux_amd64.tar.gz"
      sha256 "f918867d7804b6b3c1ddeab79a59cd3a0afa003bb63c192c5d1ef0292f3d4a12"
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
