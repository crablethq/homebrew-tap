# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.14.0/crablet-darwin-arm64.tar.gz"
      sha256 "237fb8f016859c05990f7f36cb1bde75c546d1b73e8be4717ca9e2f401a48ca3"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.14.0/crablet-darwin-x64.tar.gz"
      sha256 "edb6637dce904a4e0175435905d8a4b3f8bb178451f7da1d5e23282b23066868"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.14.0/crablet-linux-arm64.tar.gz"
      sha256 "f7acd6c8d1a8f12b286db6fa524524b1e5a56a143ea66fa54c0ac89d91ddbd33"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.14.0/crablet-linux-x64.tar.gz"
      sha256 "4f04bef15f993ef761bb89f93fe51ae541a361dddd345f4910d98a1867a76b9a"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
