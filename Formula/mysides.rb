class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.9/mysides-1.0.9-universal.tar.gz"
  sha256 "dda883186a0ceccbd94940d6509d7ccfd65e39db6f5bfe2551eca75ea061732d"
  version "1.0.9"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.9", shell_output("#{bin}/mysides version")
  end
end
