class Sievelint < Formula
  desc "Offline webhook filter AST linter, exact-decimal evaluator & MCP server for SieveHook"
  homepage "https://sievehook.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.1/sievelint_0.2.1_darwin_arm64.tar.gz"
      sha256 "01dd257d1c7ba030a8922f24cc9dbec948ab1ede20ac119fc99242b0fa4cbea3"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.1/sievelint_0.2.1_darwin_amd64.tar.gz"
      sha256 "192baa94edfcbd46e3c3a8796ecf64df665533262523fb7fcc3addef2aaa48a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.1/sievelint_0.2.1_linux_arm64.tar.gz"
      sha256 "1d3806bc3cb7824ba6579c4196f5615ecaf2985072e2c88628c5d94198e0e7c0"
    end
    on_intel do
      url "https://github.com/dnoe/sievelint/releases/download/v0.2.1/sievelint_0.2.1_linux_amd64.tar.gz"
      sha256 "db4fb54443c346e2482c8c62d9a5b3f60539090190b002bf7256d79a510de5f9"
    end
  end

  def install
    bin.install "sievelint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sievelint --version")
  end
end
