class Zebractl < Formula
  desc "Keygen, tunnel check & dead-man heartbeat CLI for ZpoolZebra"
  homepage "https://zpoolzebra.net"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/zebractl/releases/download/v0.1.0/zebractl_0.1.0_darwin_arm64.tar.gz"
      sha256 "738c32870fb8db9d1361c5ebcb91ef6302dd771b1a980e093641ef711fcf5f80"
    end
    on_intel do
      url "https://github.com/dnoe/zebractl/releases/download/v0.1.0/zebractl_0.1.0_darwin_amd64.tar.gz"
      sha256 "60a941caea1460ffdab64ed9737cf307bec77a05384ec1faec292b34afcda199"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/zebractl/releases/download/v0.1.0/zebractl_0.1.0_linux_arm64.tar.gz"
      sha256 "65129aa5c0c3dbe497d41800845a3cbe9b58193016b709ca099df3bb2f519b64"
    end
    on_intel do
      url "https://github.com/dnoe/zebractl/releases/download/v0.1.0/zebractl_0.1.0_linux_amd64.tar.gz"
      sha256 "df539e5efdd9550eb9a32de9a57084133243e8e89de4a7e25251388e4d8bf14a"
    end
  end

  def install
    bin.install "zebractl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zebractl --version")
  end
end
