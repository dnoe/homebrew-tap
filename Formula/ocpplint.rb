class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.13/ocpplint_0.1.13_darwin_arm64.tar.gz"
      sha256 "675df440323ebaa6317f60b3117eedd12a7f6d54ff363070e28a7aa6ce911931"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.13/ocpplint_0.1.13_darwin_amd64.tar.gz"
      sha256 "44512f77418cde6f708b2430541cbbc08b5061943d03ed762756f1805453efdd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.13/ocpplint_0.1.13_linux_arm64.tar.gz"
      sha256 "459e68c19c9208b9d526f0efb2d55f4c5acaa551445c103ffc5887319b6cf041"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.13/ocpplint_0.1.13_linux_amd64.tar.gz"
      sha256 "7c856ed29f9bc735564630b27fedec5060542e8771d76af0549056fb7d9b39ff"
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
