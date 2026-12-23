class Nagi < Formula
  desc "Native note taking application"
  homepage "https://github.com/terror/nagi"
  url "https://github.com/terror/nagi/archive/refs/tags/0.1.0.tar.gz"
  sha256 "81f8abb39bba0766674d3826b640c13802f0c4abfe628703d7f45f022bde5f13"
  license "CC0-1.0"
  head "https://github.com/terror/nagi.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nagi --version")
  end
end
