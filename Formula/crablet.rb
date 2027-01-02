# Written by the releases of https://github.com/crablethq/crablet-sdk.
class Crablet < Formula
  desc "Run commands in your own Linux sandbox in the cloud"
  homepage "https://crablet.dev"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.21.0/crablet-darwin-arm64.tar.gz"
      sha256 "080de27680f660ff4002f746755ac770daced7d1e883be0f9aea76284f8ee653"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.21.0/crablet-darwin-x64.tar.gz"
      sha256 "82b30850d73904a0577c53517b750623b3f5d482f1b27abfa47d8b26394dd994"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.21.0/crablet-linux-arm64.tar.gz"
      sha256 "1927932a07d226eb6cce92f89cb91393fbd696cb77423095672a9684b6527d67"
    end
    on_intel do
      url "https://github.com/crablethq/crablet-sdk/releases/download/v0.21.0/crablet-linux-x64.tar.gz"
      sha256 "b571d29bff8028f6c7063e5859a27b018c449cd380849bbb1c7441fea6b52f2b"
    end
  end

  def install
    bin.install "crablet"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crablet --version").strip
  end
end
