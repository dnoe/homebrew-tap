class Joinlint < Formula
  desc "Offline barrier spec linter, timeline simulator & MCP server for JoinHook"
  homepage "https://joinhook.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.1/joinlint_0.1.1_darwin_arm64.tar.gz"
      sha256 "6f3d7b5dbceeab7df41f9241f8778b639de99e45e29b7b6cf9e3f052c318cb0a"
    end
    on_intel do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.1/joinlint_0.1.1_darwin_amd64.tar.gz"
      sha256 "0b3f70d33f0b6474dbe3e10cbf653574f4c5e314b4b67356240a50145e712548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.1/joinlint_0.1.1_linux_arm64.tar.gz"
      sha256 "8409dbad1d8bf91b6d36be3d434c047d0fb3f2a75c39417fe23caa26f6c9f86d"
    end
    on_intel do
      url "https://github.com/dnoe/joinlint/releases/download/v0.1.1/joinlint_0.1.1_linux_amd64.tar.gz"
      sha256 "507798e13bf96789215ca7ee3fc1ac783dc9aa29a95c2c7d0658ee37f7469e33"
    end
  end

  def install
    bin.install "joinlint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/joinlint --version")
  end
end
