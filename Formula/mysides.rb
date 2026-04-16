class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.4/mysides-1.0.4-universal.tar.gz"
  sha256 "10e6f91c2b2a5370e9973b1ff9b1b1e2d5043aba0bbcfd6dbd7e75d548e625d6"
  version "1.0.4"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.4", shell_output("#{bin}/mysides version")
  end
end
