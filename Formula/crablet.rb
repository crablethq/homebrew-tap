# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.8.0/crablet-darwin-arm64.tar.gz"
      sha256 "fe809098b3cd7f9cc5c7baf517d5a65309474023f98af1d04f5d50342efd4cb3"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.8.0/crablet-darwin-x64.tar.gz"
      sha256 "5fb344d279e87044db4a3d4ed15a2633fca083c6f6c4afaf0337fb7110695391"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.8.0/crablet-linux-arm64.tar.gz"
      sha256 "f4ab004ca1d6cb140deaa5bcd9b8af3bfbbd67c10ee6491d376c910ebcde7ac3"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.8.0/crablet-linux-x64.tar.gz"
      sha256 "9f4e199161ec57f84163554413d7224f7ad7dd4ffa96e0707a629b202394e204"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
