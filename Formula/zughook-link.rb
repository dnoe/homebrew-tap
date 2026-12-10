class ZughookLink < Formula
  desc "ZUGFeRD / XRechnung EN 16931 offline linter, scrubber & Stripe CLI"
  homepage "https://zughook.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.1/zughook-link_0.2.1_darwin_arm64.tar.gz"
      sha256 "b1a980ad76791c825cf8a3b1d9691f741713bc13c9bbfeea496a761c88d1d07b"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.1/zughook-link_0.2.1_darwin_amd64.tar.gz"
      sha256 "1765dcb99c276864bd1807259c722b3627f481cb9618024900c414bf3202e7c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.1/zughook-link_0.2.1_linux_arm64.tar.gz"
      sha256 "79f5c7b68e92c8bac879a53fdc99ddba31c8ba5cc3259a01f2d7723d6e66cffd"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.1/zughook-link_0.2.1_linux_amd64.tar.gz"
      sha256 "e524d6680e8da18bb164b7347e68cec483b2bd60a0d2c29df742e99fc2687373"
    end
  end

  def install
    bin.install "zughook-link"
  end

  test do
    assert_match "zughook-link", shell_output("#{bin}/zughook-link --version")
  end
end
