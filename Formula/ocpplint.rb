class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.10/ocpplint_0.1.10_darwin_arm64.tar.gz"
      sha256 "d3bba6519c9f3d63b45ad92992a38cabef88f301b47021f1924cdb56cf562168"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.10/ocpplint_0.1.10_darwin_amd64.tar.gz"
      sha256 "67b49e03ccccc6567647ced935d059c1f714486e26165b87bd19d34e0537cb6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.10/ocpplint_0.1.10_linux_arm64.tar.gz"
      sha256 "de53932cc5d254d952c5ab6e01847b2939d3a431e38ab5dccc7f623ff61126dd"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.10/ocpplint_0.1.10_linux_amd64.tar.gz"
      sha256 "7b4ea9707ad874d31f060c493a4af520f37d3b70e6559ed69032abf03d929005"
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
