class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.10/x12lint_0.3.10_darwin_arm64.tar.gz"
      sha256 "9143aef6e19bf268355dccb8cea18a0f853eaea22f45de42d6cde43ba0d36ab2"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.10/x12lint_0.3.10_darwin_amd64.tar.gz"
      sha256 "05ad43b61eba3798eb868eeddb2b77cbb0e02082d5be81fafaf41115b455e230"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.10/x12lint_0.3.10_linux_arm64.tar.gz"
      sha256 "14beccadaf758206d75cd34f8544a72ef08ea7e2771e6a0bfc6b876012f63478"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.10/x12lint_0.3.10_linux_amd64.tar.gz"
      sha256 "7ba3cb867eb1d3a982898e4798e71345c5563011c17d9e5173b077ce2d79a059"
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
