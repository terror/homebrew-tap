class Mikage < Formula
  desc "Native control plane for coding agents"
  homepage "https://github.com/terror/mikage"
  url "https://github.com/terror/mikage/archive/refs/tags/0.4.0.tar.gz"
  sha256 "63f26280bfe2751030a28ca1253ee3d39804c6ea9f936abcbebf74d35dafcd6a"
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
