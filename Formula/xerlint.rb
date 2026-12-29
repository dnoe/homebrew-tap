class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.12/xerlint_0.1.12_darwin_arm64.tar.gz"
      sha256 "4dc8985ec1b6d50d331e82db56fb6edc7a169a107f085b168318c5fa50e363d5"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.12/xerlint_0.1.12_darwin_amd64.tar.gz"
      sha256 "5ef66a1362eb42f9b8025aeac143e857e521b094ea374561909926127a87f730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.12/xerlint_0.1.12_linux_arm64.tar.gz"
      sha256 "163ad70b78901080d31dc33869101eb6aefc909ea723c2c7397c6a1ea2572862"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.12/xerlint_0.1.12_linux_amd64.tar.gz"
      sha256 "7842eae8b1c981ce5763aed08d5ffe7b59e71f5b8c6289432214ed80ccf83e14"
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
