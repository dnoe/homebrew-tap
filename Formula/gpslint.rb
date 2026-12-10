class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.2/gpslint_0.3.2_darwin_arm64.tar.gz"
      sha256 "5a677125b36a794924493105c538934b9a209a1a9ceb08eed69ad60b2f796233"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.2/gpslint_0.3.2_darwin_amd64.tar.gz"
      sha256 "de5aab11026ebef5af04f3fd1b1f627aae4865efd77baa67a4bba6922d18c461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.2/gpslint_0.3.2_linux_arm64.tar.gz"
      sha256 "bcbd4dab20532bb045d9296b033db4f4fcbd96e4c6f9d2701d251f1edf8b1c59"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.2/gpslint_0.3.2_linux_amd64.tar.gz"
      sha256 "dcb5ef0332bd8f51fd3d05d97aa7419bb6247a3c441ced35b5ae879a76bd4a8e"
    end
  end

  def install
    bin.install "gpslint"
    bin.install "gpsconform"
  end

  test do
    assert_match "gpslint", shell_output("#{bin}/gpslint --version")
  end
end
