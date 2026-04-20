class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.10/mysides-1.0.10-universal.tar.gz"
  sha256 "81099ba5e3af2f71295c174edb088ccc5b033c32645ae67765a9382cf4b43429"
  version "1.0.10"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.10", shell_output("#{bin}/mysides version")
  end
end
