class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.11/xerlint_0.1.11_darwin_arm64.tar.gz"
      sha256 "6d7093a23820061fc2570cabbc7147604cbc62c0109d3c8fbc591b571b4568ae"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.11/xerlint_0.1.11_darwin_amd64.tar.gz"
      sha256 "ca1af0c9cdebbb05cf900d5c3e71c91177158f7049b296332c8c4c95c09b472c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.11/xerlint_0.1.11_linux_arm64.tar.gz"
      sha256 "c4694ce855c02436e033f0fc288f3dd594fd839204eaea7e456e9adbd0d49164"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.11/xerlint_0.1.11_linux_amd64.tar.gz"
      sha256 "7da0a9ed71eed0d1fe4cb5581e023f072dc1824c7f5bb120b1b1e129eeb094e0"
    end
  end

  def install
    bin.install "xerlint"
    bin.install "xerconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xerlint --version")
    assert_match version.to_s, shell_output("#{bin}/xerconform --version")
  end
end
