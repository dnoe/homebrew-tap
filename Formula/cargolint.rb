class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.16/cargolint_0.1.16_darwin_arm64.tar.gz"
      sha256 "a6a1ab6969233ab8be6d3887a20c5b4f3bb9e8d08b84a5dbbc4bf4b280be77e6"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.16/cargolint_0.1.16_darwin_amd64.tar.gz"
      sha256 "0b73a9eb9ac020b6319978734244057912cd03fcde05c5a0a1726849361c9978"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.16/cargolint_0.1.16_linux_arm64.tar.gz"
      sha256 "89eedba6966e1adf40d1868c4e3da49d5452de696e5593807e26c2edb676c4de"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.16/cargolint_0.1.16_linux_amd64.tar.gz"
      sha256 "7297ac5137aa133bf44f71854c02b1b7a155a9de6a5c6f7340f5ff25d9456cec"
    end
  end

  def install
    bin.install "cargolint"
    bin.install "cargoconform"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargolint --version")
    assert_match version.to_s, shell_output("#{bin}/cargoconform --version")
  end
end
