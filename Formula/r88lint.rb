class R88lint < Formula
  desc "BAI2 Record 88, MT940 Field 86, camt.053, NACHA & pain.001 treasury CLI"
  homepage "https://record88.dev"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.4/r88lint_v0.1.4_darwin_arm64.tar.gz"
      sha256 "4746ae94d800f278ffaaf2ebd7b2b9c9bbbbf04e65c178db2a2204ab0393699d"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.4/r88lint_v0.1.4_darwin_amd64.tar.gz"
      sha256 "0767619be3e5f93c3e56e737a5b33e97bf790f0166b7bac0ae91d8aae3080f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.4/r88lint_v0.1.4_linux_arm64.tar.gz"
      sha256 "8c486eaca06ed4538821e58a22cbc3ddd9bde1676b6683f3e962f71d8535e8fa"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.4/r88lint_v0.1.4_linux_amd64.tar.gz"
      sha256 "0c2f40c206d3819eb805de033a2d498bf7709472ffdbd1c786b70a522300fff9"
    end
  end

  def install
    bin.install "r88lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/r88lint --version")
  end
end
