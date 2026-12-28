# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.4.0/crablet-darwin-arm64.tar.gz"
      sha256 "3bc2b0acf7865812d8ff32dc44bca66bf18067ea3962db8914bec7465382f7ba"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.4.0/crablet-darwin-x64.tar.gz"
      sha256 "37deb687efda1905d4a6f17b4a42265ce7750e9ed9f26ab9acea6abeea47f222"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.4.0/crablet-linux-arm64.tar.gz"
      sha256 "c9c3b2474c86c232a98a8bb3b82ab48a9463623f8772c482dd0245b93b828c5a"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.4.0/crablet-linux-x64.tar.gz"
      sha256 "be3e70cc126b28e9fd6d524635837516c16514d21c41eeea0a2c2982a028543f"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
