# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.16.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.1/crablet-darwin-arm64.tar.gz"
      sha256 "6e54896c0ec8bc782881ee886b4ebb17ea46f42ed88c02d29696970ba42751b1"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.1/crablet-darwin-x64.tar.gz"
      sha256 "b439e9779fc48e3ade615211bb35ec9fe01da63b9224c25ef4c84b88a8e5958b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.1/crablet-linux-arm64.tar.gz"
      sha256 "7f65cc0409728818ea11f7876b5521c53bd29056c1a5e3c4657f229a140349fb"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.16.1/crablet-linux-x64.tar.gz"
      sha256 "5b118ef1474d66174a41d8f9d61ae9578dff1d563daaecddff9e5ad7c23589aa"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
