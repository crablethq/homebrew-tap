# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.20.0/crablet-darwin-arm64.tar.gz"
      sha256 "d92f2079cf45164b8e006d5533f385933a4d42e33fae9181910847919d4db6d4"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.20.0/crablet-darwin-x64.tar.gz"
      sha256 "ed7385adfeb0650f28369684f1134be61c5197e7e0e3af9771fe61e513f0628a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.20.0/crablet-linux-arm64.tar.gz"
      sha256 "f47f2b2f01d8cb9661a50710138f0510b0404e4d6d02ae9f8d67fbc9bb5d6f26"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.20.0/crablet-linux-x64.tar.gz"
      sha256 "cded80be568c1b40a9b6d9a86886f09aeb2094dd1b5e21bc21df127023d70c43"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
