# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.0/crablet-darwin-arm64.tar.gz"
      sha256 "085fd7b154f6a7701177ebadfbcfaf00123ab101495776ba1d81864cfcd5a3df"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.0/crablet-darwin-x64.tar.gz"
      sha256 "bc44a8c0618eb1f3343baaa898eeb54c27046ad19f5b0841bb70ecc5abe47e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.0/crablet-linux-arm64.tar.gz"
      sha256 "67790961aa43df4b385c390798f8946f0b48c483cfbd0c372ea9a323fa408dd8"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.0/crablet-linux-x64.tar.gz"
      sha256 "4c2a6451963e738655c3a2f16cc9537405e0b141f84b5e15bc842ee9ae3fb659"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
