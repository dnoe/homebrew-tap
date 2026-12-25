class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.9/xerlint_0.1.9_darwin_arm64.tar.gz"
      sha256 "494b824cbd54cd9edcf6893be63fe1d3d7624ad83b59b706cc35bef1c407c3fe"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.9/xerlint_0.1.9_darwin_amd64.tar.gz"
      sha256 "b3ee87d32f2a2329ab45907a262fbe76ac558aaaae9eb40550479b25550f9609"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.9/xerlint_0.1.9_linux_arm64.tar.gz"
      sha256 "e67efb0142325fc47d89344fd581a36ca1228683177f5a4d42c03af3de1d63a8"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.9/xerlint_0.1.9_linux_amd64.tar.gz"
      sha256 "e46d3a87509d562ff27a354fb336809acc31d0b8fae7eeb4cc5f731671e6e3b4"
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
