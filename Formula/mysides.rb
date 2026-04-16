class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.2/mysides-1.0.2-universal.tar.gz"
  sha256 "47972d55ff624fc9378783dd5bb56de2a35324b937a9ac1faa31333e652f9c92"
  version "1.0.2"
  license "MIT"

  depends_on :macos => :ventura

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.2", shell_output("#{bin}/mysides version")
  end
end
