# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.12.0/crablet-darwin-arm64.tar.gz"
      sha256 "0f57162cf9f8c66c9b9f5a4cf7f4f263dec65c16c4ba26224fd819e3a319f99c"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.12.0/crablet-darwin-x64.tar.gz"
      sha256 "7418ea3feeca2738aeac25432d6d7fba49fba73e696f39ea89f9a4189a8b5d70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.12.0/crablet-linux-arm64.tar.gz"
      sha256 "613558364b5c72aace6efdbc0e7b3d49d71106bb3d07507eb4dee6733d436769"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.12.0/crablet-linux-x64.tar.gz"
      sha256 "997459976caa8557cd90fe2784b14c1451fc2c8c878b1caf9d5dfc6465140e96"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
