class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.5/cargolint_0.1.5_darwin_arm64.tar.gz"
      sha256 "4c688a2c69e1b96881cb99386a2e054c3cec891bd77d905ba465e1487e3d7196"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.5/cargolint_0.1.5_darwin_amd64.tar.gz"
      sha256 "4642a48e9519368bb790308c6f6357f6632010dac702022c959439f888efd863"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.5/cargolint_0.1.5_linux_arm64.tar.gz"
      sha256 "ec39809dbb6335656479df6ab99f6756d70bb65d21af464ef077e78d6b03d622"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.5/cargolint_0.1.5_linux_amd64.tar.gz"
      sha256 "d7a21ca5e2575cb4a1917591da0fa4d7a896fad0cbebaf255b6a42bd4f1104ff"
    end
  end

  def install
    bin.install "cargolint"
    bin.install "cargoconform"
  end

  test do
    assert_match "cargolint", shell_output("#{bin}/cargolint --version")
  end
end
