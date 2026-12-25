class Spoolctl < Formula
  desc "Encrypted webhook spool pull agent, DLQ CLI, offline verifier & MCP server for SpoolHook"
  homepage "https://spoolhook.dev"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.2/spoolctl_0.2.2_darwin_arm64.tar.gz"
      sha256 "1907c40334bd7ff15e004179e0cdb0eddcdcfeceee9f5686e08c788ed41b9234"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.2/spoolctl_0.2.2_darwin_amd64.tar.gz"
      sha256 "2d70ce4e68a5a7551b49f4ec4e6249a56f86c2a7f7d45952fed4b76402744451"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.2/spoolctl_0.2.2_linux_arm64.tar.gz"
      sha256 "7955e77a0be3708fccd58494bf6ad107b15554d0bc4a20f8f4520f02ff6a1b19"
    end
    on_intel do
      url "https://github.com/dnoe/spoolctl/releases/download/v0.2.2/spoolctl_0.2.2_linux_amd64.tar.gz"
      sha256 "2532018339e9b4b698f9c586480c086e71c2d3ea23dc8d5ae6cd7171eeec9ba3"
    end
  end

  def install
    bin.install "spoolctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spoolctl --version")
  end
end
