# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.7.0/crablet-darwin-arm64.tar.gz"
      sha256 "004e02c50fa206195a2ca9181a8cff1ac4d337c9f530d4b0c35c20a5e7bd4d4b"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.7.0/crablet-darwin-x64.tar.gz"
      sha256 "41d3bf62a8dd8f836335404d3385dbc0e9df14c540e05f082e7aba15693520fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.7.0/crablet-linux-arm64.tar.gz"
      sha256 "8af43b6b528a48679fe60fbab5a480cbb8405aeff9ecb360e2f1f91b4217fd32"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.7.0/crablet-linux-x64.tar.gz"
      sha256 "93bb67d30e0e45148160913876f95192ebc59f74ff7415bc1053d7794214a78d"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
