class Spoolctl < Formula
  desc "Encrypted webhook spool pull agent, DLQ CLI, offline verifier & MCP server for SpoolHook"
  homepage "https://spoolhook.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.1.0/spoolctl_0.1.0_darwin_arm64.tar.gz"
      sha256 "0cdb1ef6b2f2d871140b7b20bc23b2ff8241502ee4a39ec7471265c498dae3be"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.1.0/spoolctl_0.1.0_darwin_amd64.tar.gz"
      sha256 "5fa1ccf69ff54e6b89220e7ebd45e5cbaa904664fbbd7c35bf2cba02e00ca43a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.1.0/spoolctl_0.1.0_linux_arm64.tar.gz"
      sha256 "b13980d2bff4a8bb0a025688a8e737fd802ac9258122a81931be06b7c173ca36"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.1.0/spoolctl_0.1.0_linux_amd64.tar.gz"
      sha256 "daa6dbacf78f89141d2a5b476f9615b40f6b4ace80ef8afc0eecedf9b150eb4c"
    end
  end

  def install
    bin.install "spoolctl"
  end

  test do
    assert_match "spoolctl", shell_output("#{bin}/spoolctl --version")
  end
end
