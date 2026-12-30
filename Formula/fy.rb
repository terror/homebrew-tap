class Fy < Formula
  desc "Embeddable lisp for Rust"
  homepage "https://github.com/terror/fy"
  url "https://github.com/terror/fy/archive/refs/tags/0.5.0.tar.gz"
  sha256 "d9a09442ddadc64e880e890cae15977f037f92908a4c10db547732ddd7d9200c"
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
