class Sievelint < Formula
  desc "Offline webhook filter AST linter, exact-decimal evaluator & MCP server for SieveHook"
  homepage "https://sievehook.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.1.0/sievelint_0.1.0_darwin_arm64.tar.gz"
      sha256 "ac8d6134a18e2caecc489e79b6373eedd18a6151fe9c14a51ff6bad41b40a64a"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.1.0/sievelint_0.1.0_darwin_amd64.tar.gz"
      sha256 "bb1e661fecc36e91974242754ee705bfd1d62358a0bc629bbc2ebb7bb4d730a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.1.0/sievelint_0.1.0_linux_arm64.tar.gz"
      sha256 "8e5686ac321b08389a12956409003b2889a0ab92d611036475093eee0962e4cd"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.1.0/sievelint_0.1.0_linux_amd64.tar.gz"
      sha256 "954e5745296c289b85d24ce5be7936caaabe7362c5f8efdb2dfa7ccea5d167bd"
    end
  end

  def install
    bin.install "sievelint"
  end

  test do
    assert_match "sievelint", shell_output("#{bin}/sievelint --version")
  end
end
