class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.12/x12lint_0.3.12_darwin_arm64.tar.gz"
      sha256 "b846672fac066c8499cc296dbc1091f36641baaaa45a45c1fee70994472705ea"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.12/x12lint_0.3.12_darwin_amd64.tar.gz"
      sha256 "c579279ce56dd8fe9df4a3614983bded322aa76c433c94064766b68032819d78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.12/x12lint_0.3.12_linux_arm64.tar.gz"
      sha256 "b979f0d4105a5cd827ceb31e4ad1e6974ad3e682dc66bffa4c6cc4e2963eb741"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.12/x12lint_0.3.12_linux_amd64.tar.gz"
      sha256 "00078ec33f8cf6d85ca1c76d024eb7e5305cc7fbfc8a3f521324545947c1ef34"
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
