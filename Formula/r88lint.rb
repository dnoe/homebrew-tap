class R88lint < Formula
  desc "BAI2 Record 88, MT940 Field 86, camt.053, NACHA & pain.001 treasury CLI"
  homepage "https://record88.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.0/r88lint_v0.1.0_darwin_arm64.tar.gz"
      sha256 "419e85df02c97733175650bdbe8dc1f0aea6f7984eb968986f4c2bf3516cae6f"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.0/r88lint_v0.1.0_darwin_amd64.tar.gz"
      sha256 "a8d0d00a8c843124190b8c91be59780a005d5632584a8999a156713301c9abb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.0/r88lint_v0.1.0_linux_arm64.tar.gz"
      sha256 "769c1b7aa6b552a33bdc3af53f85747c48fcad97e217b38a228a3c13c2a0b211"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.0/r88lint_v0.1.0_linux_amd64.tar.gz"
      sha256 "229ce08a793faea51858c631c3e74633756eb3f28ba31e14d4420bfc01a41735"
    end
  end

  def install
    bin.install "r88lint"
  end

  test do
    assert_match "r88lint", shell_output("#{bin}/r88lint --version")
  end
end
