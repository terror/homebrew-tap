class Fy < Formula
  desc "Embeddable lisp for Rust"
  homepage "https://github.com/terror/fy"
  url "https://github.com/terror/fy/archive/refs/tags/0.6.0.tar.gz"
  sha256 "d9e5f9fccab4800b8307693d12b0a1925e7317c462265af5bb6f49acbb5f419c"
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
