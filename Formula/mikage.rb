class Mikage < Formula
  desc "Native control plane for coding agents"
  homepage "https://github.com/terror/mikage"
  url "https://github.com/terror/mikage/archive/refs/tags/0.1.0.tar.gz"
  sha256 "98997424dfcda6e9b11f8d83b4011f39cd0a659bda59bbd95e0b71d4d5eb762d"
  license "CC0-1.0"
  head "https://github.com/terror/mikage.git", branch: "master"

  depends_on "rust" => :build

  on_linux do
    depends_on "zig" => :build
  end

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
    system "cargo", "install", *std_cargo_args(path: "crates/mikage-ui")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mikage --version")
  end
end
