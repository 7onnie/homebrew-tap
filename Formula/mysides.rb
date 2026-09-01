class Mysides < Formula
  desc "CLI tool for managing the macOS Finder sidebar favorites"
  homepage "https://github.com/7onnie/mysides"
  url "https://github.com/7onnie/mysides/releases/download/v1.0.11/mysides-1.0.11-arm64.tar.gz"
  sha256 "aab1d72c8d103186dc832f90f9968bd077935931bade34a02cb8809a033c3dcb"
  version "1.0.11"
  license "MIT"

  depends_on :macos => :ventura
  depends_on arch: :arm

  def install
    bin.install "mysides"
  end

  test do
    assert_match "mysides 1.0.11", shell_output("#{bin}/mysides version")
  end
end
