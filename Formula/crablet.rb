# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.0/crablet-darwin-arm64.tar.gz"
      sha256 "8109e623d8bf03b216fbc162f3dc0912eff458c908da1b44f4431e2fefd4f28a"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.0/crablet-darwin-x64.tar.gz"
      sha256 "15058622c42bb0b453dddb703c2115cdd4fac825e568ff106a4f85606474cd6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.0/crablet-linux-arm64.tar.gz"
      sha256 "0f5fd80fedcd0496283b0496da8a33f029828786581cfa92a89732f239417b00"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.0/crablet-linux-x64.tar.gz"
      sha256 "5c17b7bab52347217036513177b744375b40786f4b4c85c96c04a3c274ac936f"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
