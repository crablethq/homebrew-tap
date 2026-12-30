# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.1/crablet-darwin-arm64.tar.gz"
      sha256 "caf0ac16ad9a513b212acb695759626cdf3917c2243e4f780f0c31ad5849d6e5"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.1/crablet-darwin-x64.tar.gz"
      sha256 "2224c1dcd15f3b0919bbe8bba113277131b1ba7f2b0c6a7ac44adecf123bf977"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.1/crablet-linux-arm64.tar.gz"
      sha256 "8109655129637058bae4c88f59ddf8819251394952d52ed06ac11e9f392e1424"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.10.1/crablet-linux-x64.tar.gz"
      sha256 "477788dcba71ccfb7472c160adfb5dd333c600a2186e951d188f07ac80173217"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
