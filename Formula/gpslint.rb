class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.10/gpslint_0.3.10_darwin_arm64.tar.gz"
      sha256 "1b1e634ac9575c93c8e1dc9cfd338e3c6ce8d982aca8b1cc0881c206b534998c"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.10/gpslint_0.3.10_darwin_amd64.tar.gz"
      sha256 "cbf81ce78866cdffca8d299d77a5373ff806488af7b36d1ee7150ae887cc927e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.10/gpslint_0.3.10_linux_arm64.tar.gz"
      sha256 "67f7ba1133a2beb614c34a4adf354e9dd9fa9e0fef66f2f8e5d9916297533cb5"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.10/gpslint_0.3.10_linux_amd64.tar.gz"
      sha256 "30ede88b93116cad0bc3cc18028b29bbdb0823fa89b3f5bb44763c2d7fadf030"
    end
  end

  def install
    bin.install "gpslint"
    bin.install "gpsconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gpslint --version")
    assert_match version.to_s, shell_output("#{bin}/gpsconform --version")
  end
end
