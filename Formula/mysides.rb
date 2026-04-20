class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.7/mysides-1.0.7-universal.tar.gz"
  sha256 "c25c911ce8528270e9b689ddf1a56b9add07f4ea2d4d1cf9e92a6f9ec8315212"
  version "1.0.7"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.7", shell_output("#{bin}/mysides version")
  end
end
