class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.8/mysides-1.0.8-universal.tar.gz"
  sha256 "df4cf140a5071d2bca441bb8b117cea81cf2185bef00c35feacdeb7174266f6b"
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
