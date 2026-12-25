class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.11/ocpplint_0.1.11_darwin_arm64.tar.gz"
      sha256 "2bb617a35f2c418178c0f0dd47ea2c3d672bfacc2d925080ddf17a01c3af43dd"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.11/ocpplint_0.1.11_darwin_amd64.tar.gz"
      sha256 "05c3f64f8855e3f64b7a9ae154a7d3fa0e2e0b14a482cd9509c527d01bb3e248"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.11/ocpplint_0.1.11_linux_arm64.tar.gz"
      sha256 "f28f92294da88223333cbd9fdc3bd135d21d1ac7836eb5e44815f03b0d2158a4"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.11/ocpplint_0.1.11_linux_amd64.tar.gz"
      sha256 "be8b941006dc38c05f5509dfaaf6389f01831d4f0a05570f4b2c9170902447ed"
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
