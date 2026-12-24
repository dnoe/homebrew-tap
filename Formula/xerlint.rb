class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.7/xerlint_0.1.7_darwin_arm64.tar.gz"
      sha256 "b2df073114e0cc6b8f8a8b3995b39d2a9ef454dcfb8f37ab06b8a56e7aee63c1"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.7/xerlint_0.1.7_darwin_amd64.tar.gz"
      sha256 "3dd1b9bbad4c5e4d1dcf95e10c68d3c7daed144b5b1b607eeef76af8f97d8c1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.7/xerlint_0.1.7_linux_arm64.tar.gz"
      sha256 "6600c27f6158c1ed5bb8ed930bda91290d09143e860307f67eb901b1249f2a63"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.7/xerlint_0.1.7_linux_amd64.tar.gz"
      sha256 "b32ad3f1d6547eac0495ea03a35dec4385ccbd3a2110a97642265a69035bbff2"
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
