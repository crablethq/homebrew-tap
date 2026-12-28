# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.5.0/crablet-darwin-arm64.tar.gz"
      sha256 "a2b363f2b856c3a11eb0435aaa50ab27bd716220b2de542bdcfd5de171289b02"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.5.0/crablet-darwin-x64.tar.gz"
      sha256 "d46b47b9b355969f0693c8836eb4327a9de9229acbce7b02ca66d5cd22694d23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.5.0/crablet-linux-arm64.tar.gz"
      sha256 "473a1dad5565720a7670e98116f80f3d0752a70346154e2e4656fe05072a2572"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.5.0/crablet-linux-x64.tar.gz"
      sha256 "ee7133fce67dbe47ed0d82b355070e96128799f37273037593bedd6ac495d1bc"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
