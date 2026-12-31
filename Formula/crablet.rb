# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.0/crablet-darwin-arm64.tar.gz"
      sha256 "4453de1da0b18550ebe124032d489c44296fab47179aab1f7eadc08147c6a5d2"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.0/crablet-darwin-x64.tar.gz"
      sha256 "7eb16208a4c0236514c47d69d4a1e4b69aa68fc826c737be6beed45bd84bb495"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.0/crablet-linux-arm64.tar.gz"
      sha256 "6bcc47c6d89eb3cac7d8f4bef8ca96cb175d874eeda1f60362044aeba8555244"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.15.0/crablet-linux-x64.tar.gz"
      sha256 "67592a942aec68e1d67672822fa39e952c688a6f0dde91f6820c87f2aa5de901"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
