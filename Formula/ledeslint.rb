class Ledeslint < Formula
  desc "LEDES 1998B / 98BI V2 / XML 2.1 validator, UTBMS lookup & MCP server"
  homepage "https://ledeshook.dev"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.13/ledeslint_0.1.13_darwin_arm64.tar.gz"
      sha256 "0923bf9d849da00c54c999d65bc8e50108f5aa6866e9a325f66ba490660b51cb"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.13/ledeslint_0.1.13_darwin_amd64.tar.gz"
      sha256 "4a0140d799049b33e373ab8cfeddc128fb1d48acb488a05ae63f914d5c6b4ee1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.13/ledeslint_0.1.13_linux_arm64.tar.gz"
      sha256 "e024d061e1aaf4682dc4c4e9af7d931c72a7c4dc9133e8968fe8bd0cab5c4701"
    end
    on_intel do
      url "https://github.com/dnoe/ledeslint/releases/download/v0.1.13/ledeslint_0.1.13_linux_amd64.tar.gz"
      sha256 "edae5f564f0089b4a57482c2543aeb2f3b8e264e1da5f0ece96e39a899577cf1"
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
