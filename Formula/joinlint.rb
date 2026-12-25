class Joinlint < Formula
  desc "Offline barrier spec linter, timeline simulator & MCP server for JoinHook"
  homepage "https://joinhook.dev"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.2/joinlint_0.1.2_darwin_arm64.tar.gz"
      sha256 "70e3b584a1a85353827bb6a31791f069ce3fafd7d7f704f51f60b2e015ae9614"
    end
    on_intel do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.2/joinlint_0.1.2_darwin_amd64.tar.gz"
      sha256 "739ba491b625a832da4e76416c93c1186aaeffffa7886adcf92b0e556fface20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.2/joinlint_0.1.2_linux_arm64.tar.gz"
      sha256 "a361e33c5f29581bb9a08604c18809566e1d61d0d80b41370b4ab0f7010a84e0"
    end
    on_intel do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.2/joinlint_0.1.2_linux_amd64.tar.gz"
      sha256 "cca6685dcc56b75af55037c1c2355901af40a0e0f89b5a78084626363167830c"
    end
  end

  def install
    bin.install "joinlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/joinlint --version")
  end
end
