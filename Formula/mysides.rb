class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.8/mysides-1.0.8-universal.tar.gz"
  sha256 "7573d2247aeef2d5486e8ab303d4010b07c401547dfc8e8a0a8f88e4e657812d"
  version "1.0.8"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.8", shell_output("#{bin}/mysides version")
  end
end
