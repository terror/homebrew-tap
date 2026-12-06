class VimProfiler < Formula
  desc "Profile plugin startup times for Vim and Neovim"
  homepage "https://github.com/terror/vim-profiler"
  url "https://github.com/terror/vim-profiler/archive/refs/tags/0.1.0.tar.gz"
  sha256 "b532da164c4647e041f30c654e121581ad113720c098dc8a14af6409921a6d97"
  license "CC0-1.0"
  head "https://github.com/terror/vim-profiler.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vp --version")
  end
end
