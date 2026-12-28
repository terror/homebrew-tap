class Fy < Formula
  desc "Embeddable lisp for Rust"
  homepage "https://github.com/terror/fy"
  url "https://github.com/terror/fy/archive/refs/tags/0.2.0.tar.gz"
  sha256 "07f7ede4fd1a7aae478702f4ea8e995db137d60deb64571880532d0aa5581f97"
  license "CC0-1.0"
  head "https://github.com/terror/fy.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/fy-cli")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fy --version")
  end
end
