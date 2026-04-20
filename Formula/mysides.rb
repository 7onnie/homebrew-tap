class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.10/mysides-1.0.10-universal.tar.gz"
  sha256 "00ea8be94368120848eba50ab1ae6d4837e0ac75cb530a3883a921dd359a47c9"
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
