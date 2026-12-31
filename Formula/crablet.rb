# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.1/crablet-darwin-arm64.tar.gz"
      sha256 "305988ae913e8d14ff6adcf14de2f23c038fdd5841e404d64fb97896961f72f9"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.1/crablet-darwin-x64.tar.gz"
      sha256 "a699ad710ed9baf9fb279ed7525a8a973eed944ea8fd26b162a2b36b0099b1b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.1/crablet-linux-arm64.tar.gz"
      sha256 "a3cf7f83949c6cea71f0db1cfde96db9dcd64cea8500e1108744493282f47340"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.1/crablet-linux-x64.tar.gz"
      sha256 "e5ee122fcb80e450bbf9790c6c839a54250777ea32171158672396d58a76a1b9"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
