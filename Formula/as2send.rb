class As2send < Formula
  desc "Zero-dependency RFC 4130 AS2 client, MDN verifier & conformance CLI"
  homepage "https://as2hook.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/as2send/releases/download/v0.2.0/as2send_0.2.0_darwin_arm64.tar.gz"
      sha256 "b82054d37ae251d7b6c8a419928f663cd79802e5a7dd1d710486cd51120e61f7"
    end
    on_intel do
      url "https://github.com/dnoe/as2send/releases/download/v0.2.0/as2send_0.2.0_darwin_amd64.tar.gz"
      sha256 "f6191ac9c2562147d260d7a2015868b365102430b8908340a2e0691584d907ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/as2send/releases/download/v0.2.0/as2send_0.2.0_linux_arm64.tar.gz"
      sha256 "bd17a04adb3bec54b81152a688e5bd8c6e9c3b4eb7c858aa8d9ba24e9d5b64ce"
    end
    on_intel do
      url "https://github.com/dnoe/as2send/releases/download/v0.2.0/as2send_0.2.0_linux_amd64.tar.gz"
      sha256 "8900046b50f4be72302bd5195c4cb4047dbc2dd7a47f635c5c7a44500a621f3c"
    end
  end

  def install
    bin.install "as2send"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/as2send --version")
  end
end
