# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.13.0/crablet-darwin-arm64.tar.gz"
      sha256 "c9a17acbe092e8765cbabfd62c17b312066969a7dd33fc2206a5d5f7ff8ab048"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.13.0/crablet-darwin-x64.tar.gz"
      sha256 "ef4d4e5d4ea7e01b6a90ff637878156a98e60e41342e42a4710d6c74dae9027c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.13.0/crablet-linux-arm64.tar.gz"
      sha256 "0e19312f97f11dca76f62980baae25f8227a22ef04352ebb3fec212a3cf589f3"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.13.0/crablet-linux-x64.tar.gz"
      sha256 "2eb5b15938d3c5dbcc8e328006ae8f237994d52badf4dbb3341d31e94d667829"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
