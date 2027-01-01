class Sievelint < Formula
  desc "Offline webhook filter AST linter, exact-decimal evaluator & MCP server for SieveHook"
  homepage "https://sievehook.dev"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.2/sievelint_0.2.2_darwin_arm64.tar.gz"
      sha256 "76e9cbb673dedbe84e05631e9603205e8a8f449e28c42e2739e65aa5cfd08e6d"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.2/sievelint_0.2.2_darwin_amd64.tar.gz"
      sha256 "29c93c5eb8fa392b3b29066460053e37fcde14d18bd4031009365d6467b45c7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.2/sievelint_0.2.2_linux_arm64.tar.gz"
      sha256 "583842b0bd4d7643a3b242a4f6fb18c9990ec0043bff8c5d984f6808244ed7cd"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.2/sievelint_0.2.2_linux_amd64.tar.gz"
      sha256 "c7070a52013e83ddba7af8fafee51656aef407f03bdc93e58ccefe76d49b9aab"
    end
  end

  def install
    bin.install "sievelint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sievelint --version")
  end
end
