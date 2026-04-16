class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.1/mysides-1.0.1-universal.tar.gz"
  sha256 "336f8ac571ab5440d242175ae9a90e89e0e2d62157462e94f412fd54974d2e63"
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
