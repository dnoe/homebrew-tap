class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.11/x12lint_0.3.11_darwin_arm64.tar.gz"
      sha256 "abe60984207d72d3b125d5a1a72ce872f9b323d3ebc2e8abfa2978ad8720d179"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.11/x12lint_0.3.11_darwin_amd64.tar.gz"
      sha256 "e1e0198bd7c3277580c23a932fdc1a293f5f798851f66ac3bc32eacb7b16f420"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.11/x12lint_0.3.11_linux_arm64.tar.gz"
      sha256 "ae1c34eaa4af7fde7d9a56d57e16d7f19e665407259d6f8b2cbf22e95e32d97a"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.11/x12lint_0.3.11_linux_amd64.tar.gz"
      sha256 "65e86a4240e7e55b8ead6cc77598fc6ca849c14fd0de6310e21090d7d8ea4049"
    end
  end

  def install
    bin.install "x12lint"
    bin.install "x12conform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/x12lint --version")
    assert_match version.to_s, shell_output("#{bin}/x12conform --version")
  end
end
