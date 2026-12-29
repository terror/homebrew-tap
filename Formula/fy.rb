class Fy < Formula
  desc "Embeddable lisp for Rust"
  homepage "https://github.com/terror/fy"
  url "https://github.com/terror/fy/archive/refs/tags/0.3.0.tar.gz"
  sha256 "b835a872b82ed7b00d93a3f7a92b97c0edbbc1c21759b7393f66ce2a9074c484"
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
