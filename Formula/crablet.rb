# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.17.0/crablet-darwin-arm64.tar.gz"
      sha256 "11ca1b7e812112c068c4f57929306679d432825d0a6f6ba2a27c58ac104e55ee"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.17.0/crablet-darwin-x64.tar.gz"
      sha256 "f389b7c705dce4a12109f387b028381af95985cf539e88ed45fe4e3d522cd15d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.17.0/crablet-linux-arm64.tar.gz"
      sha256 "3a7fa76329d056e06bcc3f698514a197844a333eba571ea7282ba15f1d82dde6"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.17.0/crablet-linux-x64.tar.gz"
      sha256 "aeda333dd30e750a9da51dcb31ccca28a11b811b63b5f74b1ffe0f3e5ca218bc"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
