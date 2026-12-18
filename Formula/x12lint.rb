class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.6/x12lint_0.3.6_darwin_arm64.tar.gz"
      sha256 "f812ac74bc86988001662375763572da355127debcd388143868be93c49f8d18"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.6/x12lint_0.3.6_darwin_amd64.tar.gz"
      sha256 "ec43e42ed6d7c8471b28cea0a2fc0a47cf5c40fad15d09de6ef5ca59d9943ea0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.6/x12lint_0.3.6_linux_arm64.tar.gz"
      sha256 "82d8a05a3b5289744e6dc0d085bc0e81fd1e7f8fa531fa40733df7c3748f452c"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.6/x12lint_0.3.6_linux_amd64.tar.gz"
      sha256 "f40170a62d6f11d263c50075b6b9ad59798e32dd4dcbaa30f37a3b564efac4cd"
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
