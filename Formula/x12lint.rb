class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.14/x12lint_0.3.14_darwin_arm64.tar.gz"
      sha256 "63e5cff1fdee251b1d70d27ac073a03cdda93239025bdb1d8c91b81239567595"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.14/x12lint_0.3.14_darwin_amd64.tar.gz"
      sha256 "307bc0acbde062e6ffcc48a01b42833e0fbde487c63ddb68ea75d9f190d74123"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.14/x12lint_0.3.14_linux_arm64.tar.gz"
      sha256 "992d84bdbd0a7cd09176459e2d6c617a994d92cdcd7f205b54a32963c5ca0994"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.14/x12lint_0.3.14_linux_amd64.tar.gz"
      sha256 "3a7ccc678255d741db7a7766e52baabd2c36383132b936b02049496ec505d314"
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
