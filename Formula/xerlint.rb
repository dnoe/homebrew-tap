class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.0/xerlint_0.1.0_darwin_arm64.tar.gz"
      sha256 "819fa10a1da59ed039c6a2b056892e60761b4d44fa813dbf04f75d3db65b0732"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.0/xerlint_0.1.0_darwin_amd64.tar.gz"
      sha256 "486a9ec94b05aa1eea9c81c030adb14e6b99eddbf6da2c6e5737dfe16ea35b3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.0/xerlint_0.1.0_linux_arm64.tar.gz"
      sha256 "021f803f519629513b064897bbcdfd5f29ade03ed4aad30f35adf50ad43b5275"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.0/xerlint_0.1.0_linux_amd64.tar.gz"
      sha256 "a144d4cd299929cea4e98cbd1f74eaff2cd8b2b99ea1e283f74a26bd5e7bfd65"
    end
  end

  def install
    bin.install "xerlint"
    bin.install "xerconform"
  end

  test do
    assert_match "xerlint", shell_output("#{bin}/xerlint --version")
  end
end
