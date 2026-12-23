class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.13/cxmllint_0.1.13_darwin_arm64.tar.gz"
      sha256 "a861a9f4fb29c0c156468f731be5a426a1102c0857c3c02671143af18c6c43f4"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.13/cxmllint_0.1.13_darwin_amd64.tar.gz"
      sha256 "a93652a7a413afcda3b557164b734faf611808a4d1e873e42dc55457d1a1e22e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.13/cxmllint_0.1.13_linux_arm64.tar.gz"
      sha256 "4713dc2f43e5c77eb065485c77b89cab040615473aa669c27b189ccc96d024d3"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.13/cxmllint_0.1.13_linux_amd64.tar.gz"
      sha256 "8252cf7f88bbd0e078d2933e49e971a37f4673579cab74aabf76c90cd1d6ac0a"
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
