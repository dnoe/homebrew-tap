class Dpplint < Formula
  desc "EU Battery Passport (Reg (EU) 2023/1542 Annex XIII) & ESPR DPP validator, role splitter, QR generator & MCP server"
  homepage "https://dpphook.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dnoe/dpplint/releases/download/v0.1.1/dpplint_0.1.1_darwin_arm64.tar.gz"
      sha256 "fd5983265dd0681cfd4865e14bbfba7f131dd67de9c35dee840bafce7ccf151f"
    end
    on_intel do
      url "https://github.com/dnoe/dpplint/releases/download/v0.1.1/dpplint_0.1.1_darwin_amd64.tar.gz"
      sha256 "192508d2e5e563b22f858198b81ef835b45a9338c1e2e274e4567b655ab6c4db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dnoe/dpplint/releases/download/v0.1.1/dpplint_0.1.1_linux_arm64.tar.gz"
      sha256 "3c4243085168543b86c435593666a2cf886cbe0079696bc4564936bd7d8a3f5c"
    end
    on_intel do
      url "https://github.com/dnoe/dpplint/releases/download/v0.1.1/dpplint_0.1.1_linux_amd64.tar.gz"
      sha256 "eab62c97d01aaf78b5ee94ffa26127d4ebf37a8f25d5cb6646d079e1cd830728"
    end
  end

  def install
    bin.install "dpplint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dpplint --version")
  end
end
