class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.14/cxmllint_0.1.14_darwin_arm64.tar.gz"
      sha256 "d0ddfcfa086679aff5bdc6d3d00e27c8e07364075deeb435acec79632e61bc61"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.14/cxmllint_0.1.14_darwin_amd64.tar.gz"
      sha256 "a8d93d3e948006db17c5c1635405cb0758afaf9152d8e2ad4af6bf7e65adae66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.14/cxmllint_0.1.14_linux_arm64.tar.gz"
      sha256 "409d71ba85d0e4cac7371066708ac3c9d44fd5c00afba9d161e1da5a8a506ca5"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.14/cxmllint_0.1.14_linux_amd64.tar.gz"
      sha256 "ebf9732086deab55f0db43a127b78a366ff29c4c7751bd9950621b913a07b6ee"
    end
  end

  def install
    bin.install "cxmllint"
    bin.install "cxmlconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cxmllint --version")
    assert_match "Usage of", shell_output("#{bin}/cxmlconform -h 2>&1")
  end
end
