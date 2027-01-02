class Epcislint < Formula
  desc "EPCIS 2.0 / DSCSA / FSMA 204 validator, aggregation tree verifier, GS1 Digital Link decoder & MCP server"
  homepage "https://epcishook.dev"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/epcislint/releases/download/v0.1.4/epcislint_0.1.4_darwin_arm64.tar.gz"
      sha256 "50339c7216f2d8ec09fa0fac1141bfd30d80d995854169cfbd87ebd6ad319940"
    end
    on_intel do
      url "https://github.com/dnoe/epcislint/releases/download/v0.1.4/epcislint_0.1.4_darwin_amd64.tar.gz"
      sha256 "13f685e7930dbb47bbc0b02412b5e74179a899bc40a73a232fd89ec92b939c7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/epcislint/releases/download/v0.1.4/epcislint_0.1.4_linux_arm64.tar.gz"
      sha256 "8f255cd69804cf79b67ffa8b37e46233a53893b7ea2c735a9b64ccc2d02fb218"
    end
    on_intel do
      url "https://github.com/dnoe/epcislint/releases/download/v0.1.4/epcislint_0.1.4_linux_amd64.tar.gz"
      sha256 "e48cbb8b78e58baee3146ae03f0e93ce2f0aaac75fcb58fb2a7f676b42e52f18"
    end
  end

  def install
    bin.install "epcislint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/epcislint --version")
  end
end
