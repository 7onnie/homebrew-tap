class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.6/mysides-1.0.6-universal.tar.gz"
  sha256 "8c0d2eb14a4193653326efb6a4e12773aa2dc5019fe20e2a427073396eae208d"
  version "1.0.6"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.6", shell_output("#{bin}/mysides version")
  end
end
