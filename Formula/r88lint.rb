class R88lint < Formula
  desc "BAI2 Record 88, MT940 Field 86, camt.053, NACHA & pain.001 treasury CLI"
  homepage "https://record88.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.2/r88lint_v0.1.2_darwin_arm64.tar.gz"
      sha256 "a5f40f40341754021c4a59f4666a625dae45bc5ee0a9e4c7bc9737c744c522a0"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.2/r88lint_v0.1.2_darwin_amd64.tar.gz"
      sha256 "c061e451d2a8fa0a1b90af374be57693d8f89b1c9711968b33d132f84450fc32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.2/r88lint_v0.1.2_linux_arm64.tar.gz"
      sha256 "823d64af463d42a922d6d1c1e002e9c9e38071329ef75807bab74cd17513cb73"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.2/r88lint_v0.1.2_linux_amd64.tar.gz"
      sha256 "1c3454dbb31adaa419ff24e10d5c34c9971377c9b8ffbeee5873926007edc1b8"
    end
  end

  def install
    bin.install "r88lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/r88lint --version")
  end
end
