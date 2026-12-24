class Sftpbridge < Formula
  desc "Zero-CGO SFTP pull CLI & agent with strict known_hosts pinning and atomic watermarks"
  homepage "https://github.com/dnoe/sftpbridge"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/sftpbridge/releases/download/v0.1.0/sftpbridge_0.1.0_darwin_arm64.tar.gz"
      sha256 "88bbae78786e4ce5668c3e6e441154ad5895e0b29478b793b249b22a2d3be85f"
    end
    on_intel do
      url "https://github.com/dnoe/sftpbridge/releases/download/v0.1.0/sftpbridge_0.1.0_darwin_amd64.tar.gz"
      sha256 "8f653dbd66396cc726632616912e13c3f4285f63205a68bbbce6ccc90a779e18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/sftpbridge/releases/download/v0.1.0/sftpbridge_0.1.0_linux_arm64.tar.gz"
      sha256 "b14b1df3066e48d7fca4c1dd5d855b87ded01a79692ece3d623185e5bf041650"
    end
    on_intel do
      url "https://github.com/dnoe/sftpbridge/releases/download/v0.1.0/sftpbridge_0.1.0_linux_amd64.tar.gz"
      sha256 "e6cf3d0b5c112004e66534dedbe9c3f1667030b20dd15a61f76fea8f6222030a"
    end
  end

  def install
    bin.install "sftpbridge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sftpbridge --version")
  end
end
