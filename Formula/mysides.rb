class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.5/mysides-1.0.5-universal.tar.gz"
  sha256 "b5821b057fadb88739305f2a55d0c6ed18e7a043c2358e54e1f06883147187b2"
  version "1.0.5"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.5", shell_output("#{bin}/mysides version")
  end
end
