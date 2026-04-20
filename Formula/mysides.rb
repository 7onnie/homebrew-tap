class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.11/mysides-1.0.11-universal.tar.gz"
  sha256 "3f32689d9ebef62781cd3b0645e31e5a46486e496c7124e7ed56ffeb4932711f"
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
