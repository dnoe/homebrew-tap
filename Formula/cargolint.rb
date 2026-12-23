class Cargolint < Formula
  desc "IATA Cargo-IMP validator, AWB Mod-7 checker, redactor & MCP server"
  homepage "https://cargohook.dev"
  version "0.1.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.14/cargolint_0.1.14_darwin_arm64.tar.gz"
      sha256 "968aac2c09aa1dad0005b7b80cc477820357a05227d2e96408906c8401b96970"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.14/cargolint_0.1.14_darwin_amd64.tar.gz"
      sha256 "7558e4709a26c80663eff72a09b7af69f1df76dc2e9f6d9d869018201977c6af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.14/cargolint_0.1.14_linux_arm64.tar.gz"
      sha256 "064078cea3ed2a21336971bb39c3d2b1c7e755cbb48a5942bc63cf84bd7cef6e"
    end
    on_intel do
      url "https://github.com/dnoe/cargolint/releases/download/v0.1.14/cargolint_0.1.14_linux_amd64.tar.gz"
      sha256 "413944d0b208f5d2bea442a49ec13a31d0dab0e557420bd99a8f40dc86a55327"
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
