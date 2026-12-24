class Fy < Formula
  desc "Embeddable lisp for Rust"
  homepage "https://github.com/terror/fy"
  url "https://github.com/terror/fy/archive/refs/tags/0.1.0.tar.gz"
  sha256 "26d1ed26694ef6a93a1f49fd05e04652a156c25989b7b8bbce857061c78b4c94"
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
