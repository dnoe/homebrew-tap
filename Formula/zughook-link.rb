class ZughookLink < Formula
  desc "ZUGFeRD / XRechnung EN 16931 offline linter, scrubber & Stripe CLI"
  homepage "https://zughook.dev"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.2/zughook-link_0.2.2_darwin_arm64.tar.gz"
      sha256 "218bb6165f1687ea239013515539ca17a02837f68f0efa40fe5690a05558d9c3"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.2/zughook-link_0.2.2_darwin_amd64.tar.gz"
      sha256 "da1d45c6a2cceb8ac4855b7f087ca38ed490e58f1a91d817104b6b77f520b653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.2/zughook-link_0.2.2_linux_arm64.tar.gz"
      sha256 "23e375c788000976e630fd6607f84f9dd0eaa028ef2f56c874e38f0da103c1c4"
    end
    on_intel do
      url "https://github.com/dnoe/zughook-link/releases/download/v0.2.2/zughook-link_0.2.2_linux_amd64.tar.gz"
      sha256 "f0495262cfa8d04d0e9deed729aa63e7efc81280e3f69351d781bc3b6531d9e0"
    end
  end

  def install
    bin.install "zughook-link"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zughook-link --version")
  end
end
