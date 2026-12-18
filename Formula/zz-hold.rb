class ZzHold < Formula
  desc "Root-isolated zfs hold daemon and SSH forced-command gatekeeper"
  homepage "https://zpoolzebra.net"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/zz-hold/releases/download/v0.1.0/zz-hold_0.1.0_darwin_arm64.tar.gz"
      sha256 "91758179e7e3ef8c78207063027b894b9d9f37b3e4e19702f6ce8cd12e361e09"
    end
    on_intel do
      url "https://github.com/dnoe/zz-hold/releases/download/v0.1.0/zz-hold_0.1.0_darwin_amd64.tar.gz"
      sha256 "86845f9f2cba2995ed852f1d25f9036e0927c09db816e408c7eeb6f030a9f5dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/zz-hold/releases/download/v0.1.0/zz-hold_0.1.0_linux_arm64.tar.gz"
      sha256 "16e1b9ee1492b6091cb0ae2773d8a3203b43bb5fbf400f259032b89d67272264"
    end
    on_intel do
      url "https://github.com/dnoe/zz-hold/releases/download/v0.1.0/zz-hold_0.1.0_linux_amd64.tar.gz"
      sha256 "2ff1dfa5679d005c9065ecaa573ae3a07fcf90c837167130e76f35f461f5bcab"
    end
  end

  def install
    bin.install "zfs-holdd"
    bin.install "zz-gatekeeper"
  end

  test do
    assert_match "Usage of zfs-holdd", shell_output("#{bin}/zfs-holdd -h 2>&1", 2)
    assert_match "Usage of zz-gatekeeper", shell_output("#{bin}/zz-gatekeeper -h 2>&1", 2)
  end
end
