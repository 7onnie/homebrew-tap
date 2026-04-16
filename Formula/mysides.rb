class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.0/mysides-1.0.0-universal.tar.gz"
  sha256 "88b1b7e2ae8e984ba58b8e6eeaa75831957ae8f6b176d59fb5f22250205f602b"
  version "1.0.0"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.0", shell_output("#{bin}/mysides version")
  end
end
