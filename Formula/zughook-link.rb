class ZughookLink < Formula
  desc "ZUGFeRD / XRechnung EN 16931 offline linter, scrubber & Stripe CLI"
  homepage "https://zughook.dev"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.3/zughook-link_0.2.3_darwin_arm64.tar.gz"
      sha256 "d4b7f46902d107636c638fc786189ef1eb485093eee4df5626f22f3107315ae2"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.3/zughook-link_0.2.3_darwin_amd64.tar.gz"
      sha256 "9a0a076f2b97fcdaf5978c3865f0fba34e388f36343f0bcd9378fede8d8dab9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.3/zughook-link_0.2.3_linux_arm64.tar.gz"
      sha256 "8784dab68ac9e2114c22a49325ca53ac565f5972e03ef98ac657c5856e115278"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.3/zughook-link_0.2.3_linux_amd64.tar.gz"
      sha256 "ae3ef068fc861b3d14fc440cb535d75849d6a66382afbe35ac896efd6f994f36"
    end
  end

  def install
    bin.install "zughook-link"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zughook-link --version")
  end
end
