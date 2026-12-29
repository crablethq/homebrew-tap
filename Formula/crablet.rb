# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.6.0/crablet-darwin-arm64.tar.gz"
      sha256 "3befca1f69367706bf9e018916a17da59e0ed08cd97cd4d30a0740d2f0af8f54"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.6.0/crablet-darwin-x64.tar.gz"
      sha256 "7d9bca7d56f56dba13a427d970384d23b5015b30d7945c3767f58dd2e1f1edd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.6.0/crablet-linux-arm64.tar.gz"
      sha256 "2378dc3207a68beaf479b7beaf784089069f7c4c2e634d04a3f461b2a5a6bc16"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.6.0/crablet-linux-x64.tar.gz"
      sha256 "362363896d94ae01211bedf5c9e63024adb021ece2ba5dcb247a76835282fb01"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
