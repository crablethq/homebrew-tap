# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.3.0/crablet-darwin-arm64.tar.gz"
      sha256 "c2f4c2f3d97bcf444469f55029b1f88fd6163a052b2cb202dc1493ae47e95c8c"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.3.0/crablet-darwin-x64.tar.gz"
      sha256 "fcd04c07c8fbecdf3d5a8d2d1585831eafb236ba729741a3ab172dde57633f4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.3.0/crablet-linux-arm64.tar.gz"
      sha256 "5c69a5e29abe58b401ce29a9834d8ecaa3c925f5bf296504567f3f4e7c50489d"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.3.0/crablet-linux-x64.tar.gz"
      sha256 "4a6730d7dfd47e9adf8bb7581308eb1fe31f037eebb66d25fb26e680187edfd9"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
