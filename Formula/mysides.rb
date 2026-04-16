class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.3/mysides-1.0.3-universal.tar.gz"
  sha256 "a4292453318a40d2b7d34bdca1c87758507d5aa43586f79ce9f68e4ce0e54ebc"
  version "1.0.3"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.3", shell_output("#{bin}/mysides version")
  end
end
