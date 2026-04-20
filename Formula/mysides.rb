class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.11/mysides-1.0.11-universal.tar.gz"
  sha256 "4aa4e9a73b9baa10c29bab65049276dfa4ff9454f8508d0b2b2ac22401cfdf3c"
  version "1.0.11"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.11", shell_output("#{bin}/mysides version")
  end
end
