class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.8/cargolint_0.1.8_darwin_arm64.tar.gz"
      sha256 "47341b7c5265df25d99cb477fd093eb494b9b5744ea65569c60ea8a1ce6b0fce"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.8/cargolint_0.1.8_darwin_amd64.tar.gz"
      sha256 "a50611abe7aa97a58f647827ca817bb8ad55d9c59e9e6cd31e5b92a116e07c73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.8/cargolint_0.1.8_linux_arm64.tar.gz"
      sha256 "17b9021ad25cdd776f0fbc2738a8f0514c22d40ff488df807a727ee0f2e2cb3c"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.8/cargolint_0.1.8_linux_amd64.tar.gz"
      sha256 "a411a26f66732f7b3f02ae906aad1d0fa4e1e48fe3d62b0315a62b2c99e72cb7"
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
