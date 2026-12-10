class Ocpplint < Formula
  desc "OCPP 1.6-J & 2.0.1 EV charger simulator, JSONL trace linter & MCP server"
  homepage "https://ocpphook.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.2/ocpplint_0.1.2_darwin_arm64.tar.gz"
      sha256 "4c955a347b4ddc5e0dea95ac21a96dd13343d1bda3c9916daa9709512914ed3a"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.2/ocpplint_0.1.2_darwin_amd64.tar.gz"
      sha256 "ef5c023a572202066a9bc46f3be3780a1ead1517be31150b0f593a02c091f70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.2/ocpplint_0.1.2_linux_arm64.tar.gz"
      sha256 "73b78c3b308dbf96668afdc5ff074f3a973f87e7fafb80f2d072c9d2fbfc81bc"
    end
    on_intel do
      url "https://github.com/dnoe/ocpplint/releases/download/v0.1.2/ocpplint_0.1.2_linux_amd64.tar.gz"
      sha256 "8e8d8d58fdb213bfecacae8f1807316544eb182ba5ee15a795adb6b909d263d3"
    end
  end

  def install
    bin.install "ocpplint"
    bin.install "ocppconform"
  end

  test do
    assert_match "ocpplint", shell_output("#{bin}/ocpplint --version")
  end
end
