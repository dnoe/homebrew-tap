class R88lint < Formula
  desc "BAI2 Record 88, MT940 Field 86, camt.053, NACHA & pain.001 treasury CLI"
  homepage "https://record88.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.3/r88lint_v0.1.3_darwin_arm64.tar.gz"
      sha256 "4044929017c1745530374573ac1afc4b87971a221eef59c89769cb266baba6c2"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.3/r88lint_v0.1.3_darwin_amd64.tar.gz"
      sha256 "ad46a6b467ded0d4969f276874e64f9d5bf3b5287be4843ab5ad89a97a41a56d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.3/r88lint_v0.1.3_linux_arm64.tar.gz"
      sha256 "6721fee0c544e4a97f13c4d2406750d89ab9b4ff8c51b72b15ed8951b0e06c53"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.3/r88lint_v0.1.3_linux_amd64.tar.gz"
      sha256 "7c205367dfca7407b9219ba9cc81298113705b9402d2c53bd31615e67d9ca5ad"
    end
  end

  def install
    bin.install "r88lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/r88lint --version")
  end
end
