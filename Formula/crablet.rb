# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.19.0/crablet-darwin-arm64.tar.gz"
      sha256 "1e935642cbfe60d0c582aefc9468c5c80b2840d1a0d0b13b8343ff947da6601d"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.19.0/crablet-darwin-x64.tar.gz"
      sha256 "c508e67c183711663afb1e87af3d2fac9a9d74606b736b2951898ab2632348c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.19.0/crablet-linux-arm64.tar.gz"
      sha256 "da4bce3a2dfa1e8c09464a73ab83dc186eb26cb1e92b2cf1961dcc0741d94a9f"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.19.0/crablet-linux-x64.tar.gz"
      sha256 "c574fdd3f0dd1d7a6bc87008261b5f5ffcb892027d529eca6861936ce0806b3b"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
