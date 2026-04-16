class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "71426e299eee796583b06ebc2e9af12f399a1fd1d7599ce27f34d253b0756266"
  license "MIT"

  depends_on xcode: ["14.0", :build]
  depends_on :macos => :ventura

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/mysides"
  end

  test do
    # 'list' reads ~/Library — just verify the binary runs and exits cleanly
    assert_match "mysides", shell_output("#{bin}/mysides version")
  end
end
