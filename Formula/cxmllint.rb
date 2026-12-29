class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.17/cxmllint_0.1.17_darwin_arm64.tar.gz"
      sha256 "996625e13f7f71a5bfac6d9693e44d1f6c424eccfc5f4aa8b8d3b78f36050e49"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.17/cxmllint_0.1.17_darwin_amd64.tar.gz"
      sha256 "66f2024245867ebf9555e5316828fd595041ff9bff41e341d861053f8e19766f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.17/cxmllint_0.1.17_linux_arm64.tar.gz"
      sha256 "5a563fea05cdae0317d46ba88a9437675867901806db3928687da2485c95293a"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.17/cxmllint_0.1.17_linux_amd64.tar.gz"
      sha256 "85f872b24262a9e45005f97a941e97be2c20ec1eb532d0d3de51e6d6885ba24a"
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
