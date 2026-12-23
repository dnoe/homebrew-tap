class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.7/gpslint_0.3.7_darwin_arm64.tar.gz"
      sha256 "c20ff9687bb97e5a39e0d5904bf4ecd8e92b61e27b9431bf48e139e3a394fece"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.7/gpslint_0.3.7_darwin_amd64.tar.gz"
      sha256 "913476eaa019b570b0c0a88fc1e0ddee89aa7b1932047ca4e9d1b07919149cb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.7/gpslint_0.3.7_linux_arm64.tar.gz"
      sha256 "e8028daf27028f95218cef4e1b09feeae0c7d82a6796e0f23b042a6c8dcceaf8"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.7/gpslint_0.3.7_linux_amd64.tar.gz"
      sha256 "ec5fe521c108a030bf5dda89f372989b363ae57b759cc4d898d40eb6ddafc3ee"
    end
  end

  def install
    bin.install "gpslint"
    bin.install "gpsconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpslint --version")
    assert_match version.to_s, shell_output("#{bin}/gpsconform --version")
  end
end
