# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.18.0/crablet-darwin-arm64.tar.gz"
      sha256 "366d540ce880a4ae52e883bf1782c80169d9faf9e939ce8cf1d0d72ea9be8962"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.18.0/crablet-darwin-x64.tar.gz"
      sha256 "291197626ce02158f4f173b46d78b6da1f529bac3f5f04f38357da1384cc6e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.18.0/crablet-linux-arm64.tar.gz"
      sha256 "663ed6dc83ac06fd7fd3db708bb333d0a370b40bff613dc40b77980b72cd2e82"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.18.0/crablet-linux-x64.tar.gz"
      sha256 "f14dd1a87fb71f09255a401627bfd45a1ca7c1749ee027f8a793b9ff8b40a8bc"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
