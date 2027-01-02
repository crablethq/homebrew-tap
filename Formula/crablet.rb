# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.22.0/crablet-darwin-arm64.tar.gz"
      sha256 "0bbb157b2530ed760a82da090bc4fe5c66be9ca1fa62fd7a0d26cdf9b2ece8a3"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.22.0/crablet-darwin-x64.tar.gz"
      sha256 "127d5e826edb809c447dbe6c87377ab933c2e0c062891538b6d96fe7cdafc7c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.22.0/crablet-linux-arm64.tar.gz"
      sha256 "92d0b20dbe6d6c4a4df6d198f14f2cf2520576bda97e7faab820dd056b78dbcc"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.22.0/crablet-linux-x64.tar.gz"
      sha256 "17643b8e5690539201bdabac18a3dc2c2b114ec9bc42ea5084248404be2cbd5e"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
