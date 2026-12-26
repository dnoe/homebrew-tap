class Gpslint < Formula
  desc "Teltonika, Queclink, GT06 & CalAmp binary/ASCII decoder & MCP server"
  homepage "https://gpshook.dev"
  version "0.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.9/gpslint_0.3.9_darwin_arm64.tar.gz"
      sha256 "70bceab91a58bf3ce1c1e433c2c6766ffe3cec49dfad0a108ca0a7107f9206c3"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.9/gpslint_0.3.9_darwin_amd64.tar.gz"
      sha256 "cd0134e00616af2041f671f842ed19fdb4120470d7830eb8a921ed6175875b19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.9/gpslint_0.3.9_linux_arm64.tar.gz"
      sha256 "c2e0c7d8a7b4f28c996d3bb4d6b8f2099e66408b327dbd377c2a270a8fc6ef8b"
    end
    on_intel do
      url "https://github.com/dnoe/gpslint/releases/download/v0.3.9/gpslint_0.3.9_linux_amd64.tar.gz"
      sha256 "32f69cc80b270c6498d8ab1e2329e2f22b767c1df619bdf3cbc71a2e9fe02365"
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
