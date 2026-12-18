class As2send < Formula
  desc "Zero-dependency RFC 4130 AS2 client, MDN verifier & conformance CLI"
  homepage "https://as2hook.dev"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/as2send/releases/download/v0.1.3/as2send_0.1.3_darwin_arm64.tar.gz"
      sha256 "2bdc2a7f7233d55ac9be3c9eed937f718d2895fb2bc4dc9ceeb68fbec2bc9598"
    end
    on_intel do
      url "https://github.com/dnoe/as2send/releases/download/v0.1.3/as2send_0.1.3_darwin_amd64.tar.gz"
      sha256 "413f3061e00600e90439c82672ed4361791358d9d8c33c4afe72ee620229a8f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/as2send/releases/download/v0.1.3/as2send_0.1.3_linux_arm64.tar.gz"
      sha256 "c7a9afca09bc73a1a49fea445d66325f7480addc3ad739117dd95308f646da1a"
    end
    on_intel do
      url "https://github.com/dnoe/as2send/releases/download/v0.1.3/as2send_0.1.3_linux_amd64.tar.gz"
      sha256 "d6edff92d82ec85e6d63c42faf28169bf626dbec3937fa01dfb35eaac62b5341"
    end
  end

  def install
    bin.install "as2send"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/as2send --version")
  end
end
