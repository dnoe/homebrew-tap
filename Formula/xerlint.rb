class Xerlint < Formula
  desc "Primavera P6 .xer & MSPDI .xml validator, DCMA 14-point auditor, redactor & MCP server"
  homepage "https://xerhook.dev"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.5/xerlint_0.1.5_darwin_arm64.tar.gz"
      sha256 "62a84fd85608fcc3ebe91b95584c92c57341fdd3d65d8ea767c63c846b53275d"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.5/xerlint_0.1.5_darwin_amd64.tar.gz"
      sha256 "a22df2a073664c1ab812f742fdccea50764a613b457da6d4a33608edfab2b5b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.5/xerlint_0.1.5_linux_arm64.tar.gz"
      sha256 "781d27e2dba7cafd8e8fdfdde7c52da1253595b7275abfdf1d83435b61b663cb"
    end
    on_intel do
      url "https://github.com/dnoe/xerlint/releases/download/v0.1.5/xerlint_0.1.5_linux_amd64.tar.gz"
      sha256 "0f22d26c7b2903a04e5e96510e5b190eae3f1ca3f804a4ba4b4aa12c2df45fa0"
    end
  end

  def install
    bin.install "xerlint"
    bin.install "xerconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xerlint --version")
    assert_match version.to_s, shell_output("#{bin}/xerconform --version")
  end
end
