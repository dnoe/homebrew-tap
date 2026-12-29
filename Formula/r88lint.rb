class R88lint < Formula
  desc "BAI2 Record 88, MT940 Field 86, camt.053, NACHA & pain.001 treasury CLI"
  homepage "https://record88.dev"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.5/r88lint_v0.1.5_darwin_arm64.tar.gz"
      sha256 "ef6a295255b93d260b5ca93336b2835edaf3f2187a93b71bef81b80a5e270826"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.5/r88lint_v0.1.5_darwin_amd64.tar.gz"
      sha256 "d710c0cb06fa161894e6090aab6840b8d239d6cbc21f8d64f983010af0d007c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.5/r88lint_v0.1.5_linux_arm64.tar.gz"
      sha256 "e8d65ed889db985d0186f32a1e11a9e749f59fe81455ac182c12f5d5fd719539"
    end
    on_intel do
      url "https://github.com/dnoe/r88lint/releases/download/v0.1.5/r88lint_v0.1.5_linux_amd64.tar.gz"
      sha256 "1d5415a29e9494e22db70422faa66d78b5ee19b57748762c8aa8bd2693482c4e"
    end
  end

  def install
    bin.install "r88lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/r88lint --version")
  end
end
