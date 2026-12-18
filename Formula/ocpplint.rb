class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.7/ocpplint_0.1.7_darwin_arm64.tar.gz"
      sha256 "a9629a5633d121dfe372c4e9d763472c3f5e74dd40355667b11fb469f90f9585"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.7/ocpplint_0.1.7_darwin_amd64.tar.gz"
      sha256 "294daa8aeb648043da38fd7faee2b87c10b9ee878746508893a8163e2a7b1435"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.7/ocpplint_0.1.7_linux_arm64.tar.gz"
      sha256 "60ed5bda5a677199a21fdc80f20c26381c89814c5a7ef2f4ebe7439d588062ac"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.7/ocpplint_0.1.7_linux_amd64.tar.gz"
      sha256 "5d91b28566781c07e703d7045a64096f0b4f6852932896b090d4513e1555e5fc"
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
