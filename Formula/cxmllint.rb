class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.3/cxmllint_0.1.3_darwin_arm64.tar.gz"
      sha256 "35fd91a7c4df62cf69ec1d6f849c69424011ea3f759ce6543473d7a86d289a23"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.3/cxmllint_0.1.3_darwin_amd64.tar.gz"
      sha256 "5f147abe8b1447268984a659342ee67d85ea99153c688f619f19cfa5a6e18abd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.3/cxmllint_0.1.3_linux_arm64.tar.gz"
      sha256 "a6ac04e92069a07d1e3a1bbccbca4918fbaab143dec4290ee51d9ebc9e5483a8"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.3/cxmllint_0.1.3_linux_amd64.tar.gz"
      sha256 "68d52620d4ca70b2af492d0e45945c5dfe68a1a7a00e6156262ca2e6d377203f"
    end
  end

  def install
    bin.install "cxmllint"
    bin.install "cxmlconform"
  end

  test do
    assert_match "cxmllint", shell_output("#{bin}/cxmllint --version")
  end
end
