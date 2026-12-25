class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.13/x12lint_0.3.13_darwin_arm64.tar.gz"
      sha256 "6b884fff619f34acc273c11b948ec8b7dc4e4ce41dee5af136b4bffc9b337afd"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.13/x12lint_0.3.13_darwin_amd64.tar.gz"
      sha256 "e01b21e40bdb26961f2e783eba11f47116e9c2f2286387b01968afb25a0976e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.13/x12lint_0.3.13_linux_arm64.tar.gz"
      sha256 "464ace18136c76ae0cdce885ca40ad0bf9fa583d3232c4cfd9f7af03cc6cc9d9"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.13/x12lint_0.3.13_linux_amd64.tar.gz"
      sha256 "c22adf5f3cb7db650f2d52ed4fc5c444cb00b7a021268f97ba01e8a79d73c651"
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
