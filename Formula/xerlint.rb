class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.8/xerlint_0.1.8_darwin_arm64.tar.gz"
      sha256 "343bb3223fd2ce8a0d6e1a7449b54f8204544f75823a08576fdb42e9c5426cbd"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.8/xerlint_0.1.8_darwin_amd64.tar.gz"
      sha256 "6a7cae97e7dfa3c20fdfb5d8d950139fadfb784e4603dd0595ec06abba4fa1f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.8/xerlint_0.1.8_linux_arm64.tar.gz"
      sha256 "6bc4b1e710d6c0ac4a815d02d20d52c06d05b75cbb5643087bc41aca09e1d69e"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.8/xerlint_0.1.8_linux_amd64.tar.gz"
      sha256 "6fa0c9ba7e972a01ddff705d352b4e51b90264a38f38d45cc2072ebf2e0a0b81"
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
