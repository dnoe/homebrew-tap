class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.8/gpslint_0.3.8_darwin_arm64.tar.gz"
      sha256 "4bd69d10e133771f2733674218168f39f1633d94b117853730846a84a80ce574"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.8/gpslint_0.3.8_darwin_amd64.tar.gz"
      sha256 "2d1d9b972d279976e64d123c63d6d6bfec0a91905c3deafb722f8341b161bbb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.8/gpslint_0.3.8_linux_arm64.tar.gz"
      sha256 "59534433991d0daf21d4b1f102431e63a36097766324a47246b35ea09d78c841"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.8/gpslint_0.3.8_linux_amd64.tar.gz"
      sha256 "eb0dd3cdfb8000b7f7d77a77e056f1ddd6908cc59729db6ccb36181ad33ddc72"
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
