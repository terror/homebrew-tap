class Mikage < Formula
  desc "Native control plane for coding agents"
  homepage "https://github.com/terror/mikage"
  url "https://github.com/terror/mikage/archive/refs/tags/0.5.0.tar.gz"
  sha256 "fa56eb118444d5a1323ab8b23803d9c22ec37444226d9225b6b1d6e0d62be57c"
  license "CC0-1.0"
  head "https://github.com/terror/mikage.git", branch: "master"

  depends_on "rust" => :build

  on_linux do
    depends_on "zig" => :build
  end

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
    system "cargo", "install", *std_cargo_args(path: "crates/mikage-desktop")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mikage --version")
  end
end
