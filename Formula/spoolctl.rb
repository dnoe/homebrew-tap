class Spoolctl < Formula
  desc "Encrypted webhook spool pull agent, DLQ CLI, offline verifier & MCP server for SpoolHook"
  homepage "https://spoolhook.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.1/spoolctl_0.2.1_darwin_arm64.tar.gz"
      sha256 "1752a7066a8f3563821e57dd62c0aeec1881f5927d37b7a8eabc5688b7a79677"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.1/spoolctl_0.2.1_darwin_amd64.tar.gz"
      sha256 "46debabdea9a1d048e3e5a75c4d70fd0fd919e2773f1ec228115f7fa70e508ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.1/spoolctl_0.2.1_linux_arm64.tar.gz"
      sha256 "a552e59f2dd35d6ef02f880a084ba7676ca14cb27bf1b395f354b57e8a7f7460"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.1/spoolctl_0.2.1_linux_amd64.tar.gz"
      sha256 "15227e1d3a08567e07ae8f095c0392ce026e9874aaecc9a54236796c78fa6dcd"
    end
  end

  def install
    bin.install "spoolctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spoolctl --version")
  end
end
