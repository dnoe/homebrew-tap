class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.4/gpslint_0.3.4_darwin_arm64.tar.gz"
      sha256 "735530b9cb793593000fb0d7d59010c44b01ab6470605db092c56ef1c79c1018"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.4/gpslint_0.3.4_darwin_amd64.tar.gz"
      sha256 "ded874aaef59e46cdfce0b57355c7e5d62c7a4f2d53c88650c46e47c84145db8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.4/gpslint_0.3.4_linux_arm64.tar.gz"
      sha256 "7a0a4bf2fb68771afb8e87c949c1411573af2908d70117250491ef67ba39bfc0"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.4/gpslint_0.3.4_linux_amd64.tar.gz"
      sha256 "ffa59cbffdbf4106a880b53477bc8e840b2e1463c9fe995e3eba99b13d1d95eb"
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
