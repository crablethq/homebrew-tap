# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.9.0/crablet-darwin-arm64.tar.gz"
      sha256 "43b8a9b23a3f706b585f52fbe5cfb08be418976449aee9d43b4af1ea83d4b495"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.9.0/crablet-darwin-x64.tar.gz"
      sha256 "a96d93055f2f5ba28fa467263146f4563abd1d47c6616b61d7b0d9878f64e644"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.9.0/crablet-linux-arm64.tar.gz"
      sha256 "220b8e364ed140ffe0015661512632a5b6741458d066132e1b183e49d3523098"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.9.0/crablet-linux-x64.tar.gz"
      sha256 "a798080b75721c56a287ca4b49ae1b2df839cfdb4166ea1c9a6f980dbb39c6fb"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
