class Cxmllint < Formula
  desc "cXML 1.2 & SAP OCI 4.0/5.0 validator, math checker, buyer sim & MCP server"
  homepage "https://cxmlhook.dev"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.10/cxmllint_0.1.10_darwin_arm64.tar.gz"
      sha256 "52254c571ba87c58de98b9b619ba158cfc2043a78e90cdacbd7be65a6ff4e0c9"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.10/cxmllint_0.1.10_darwin_amd64.tar.gz"
      sha256 "21421953982b7bbce162c14cfc42da8aaf3561fcc27d2d145fd8f35dc0c0a81a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.10/cxmllint_0.1.10_linux_arm64.tar.gz"
      sha256 "bf4e71d03c1116c10c71e4b6a058ad656caf3c3d258c65ba64d2b56013986457"
    end
    on_intel do
      url "https://github.com/dnoe/cxmllint/releases/download/v0.1.10/cxmllint_0.1.10_linux_amd64.tar.gz"
      sha256 "6abfc4bc55031a92ebf4b0c097d41b3cab46390c3290c739cf360a71cf6e2ad0"
    end
  end

  def install
    bin.install "cxmllint"
    bin.install "cxmlconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cxmllint --version")
    assert_match "Usage of", shell_output("#{bin}/cxmlconform -h 2>&1")
  end
end
