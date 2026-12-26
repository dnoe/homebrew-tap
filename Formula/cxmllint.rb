class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.16/cxmllint_0.1.16_darwin_arm64.tar.gz"
      sha256 "134d75bdd2605b1ab206794af90c6de3226de0da738d91710e5f2e1c410a7cfa"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.16/cxmllint_0.1.16_darwin_amd64.tar.gz"
      sha256 "0c72221d0fa1b9071793639ea3f8b04d9661dd8626d934bac5380fe8bfccd73d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.16/cxmllint_0.1.16_linux_arm64.tar.gz"
      sha256 "15a473988119ab7333c72ff6c9d8b75755cd621713e07f276bab7ce740fc5364"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.16/cxmllint_0.1.16_linux_amd64.tar.gz"
      sha256 "a09620583164db1e62726a3e2e12f81758dd92426c0d6da0df9483936a6e0b33"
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
