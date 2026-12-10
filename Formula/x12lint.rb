class X12lint < Formula
  desc "ASC X12 linter, 856 HL hierarchy checker, redactor & MCP server"
  homepage "https://x12hook.dev"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.2/x12lint_0.3.2_darwin_arm64.tar.gz"
      sha256 "af56cbc7e5caa29033758df63280fde82384fe1cae25034ee2abcd83dbff3495"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.2/x12lint_0.3.2_darwin_amd64.tar.gz"
      sha256 "e0629d3119897970304837c0d386cd71393f54943015026870209cb7ae6eacda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.2/x12lint_0.3.2_linux_arm64.tar.gz"
      sha256 "3228bfc8c2af9296f23a9cc1a21cfee66ee6cd17e5e7133505830cd8c764af3c"
    end
    on_intel do
      url "https://github.com/dnoe/x12lint/releases/download/v0.3.2/x12lint_0.3.2_linux_amd64.tar.gz"
      sha256 "d694b7921dfc04285c0153b5e737cde9055397895582b31efc8252a653b790b5"
    end
  end

  def install
    bin.install "x12lint"
    bin.install "x12conform"
  end

  test do
    assert_match "x12lint", shell_output("#{bin}/x12lint --version")
  end
end
