class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.12/ocpplint_0.1.12_darwin_arm64.tar.gz"
      sha256 "3c690bb6f3ed3f6672701ac799fd29348b63284fd4105304fb0b2afd3986892d"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.12/ocpplint_0.1.12_darwin_amd64.tar.gz"
      sha256 "bf8c9c16ce80842e1b7a82030dbf6c1b79e73d329e2b44705300f5b1e8da53b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.12/ocpplint_0.1.12_linux_arm64.tar.gz"
      sha256 "1e069abb4ead9977d0e5e7c6b483c0edbf8ca80a30772bebf29da9f77554906f"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.12/ocpplint_0.1.12_linux_amd64.tar.gz"
      sha256 "816c0f792c0f479742ee478931b03e5015053a5fa5cca80d80b90f407a111cb2"
    end
  end

  def install
    bin.install "ocpplint"
    bin.install "ocppconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ocpplint --version")
    assert_match version.to_s, shell_output("#{bin}/ocppconform --version")
  end
end
