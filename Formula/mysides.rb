class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.1/mysides-1.0.1-universal.tar.gz"
  sha256 "2fb37f1929c3a4b8e159e8ed21d8c813042ff835209911f9efc1a2cf2992a8c8"
  version "1.0.1"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.1", shell_output("#{bin}/mysides version")
  end
end
