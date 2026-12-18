class Sievelint < Formula
  desc "Offline webhook filter AST linter, exact-decimal evaluator & MCP server for SieveHook"
  homepage "https://sievehook.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.0/sievelint_0.2.0_darwin_arm64.tar.gz"
      sha256 "4bb91c5fc7cab6487e0bad1cbe0433a2e573812492788215bb6054aba55dc9fb"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.0/sievelint_0.2.0_darwin_amd64.tar.gz"
      sha256 "e805f6a7cb6a416120f8f7675734610691c33e9ea00e96a7326c44823beb5b66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.0/sievelint_0.2.0_linux_arm64.tar.gz"
      sha256 "930914b482c5d10924b4da7493e87375e0e97e45c141de98309fe553c4d690b3"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.0/sievelint_0.2.0_linux_amd64.tar.gz"
      sha256 "4a6ef19d67f33eef99304232d587d76b94b48d015697e554be924f71e3f5b0eb"
    end
  end

  def install
    bin.install "sievelint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sievelint --version")
  end
end
