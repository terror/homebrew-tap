class JustLsp < Formula
  desc "Language server for just"
  homepage "https://github.com/terror/just-lsp"
  url "https://github.com/terror/just-lsp/archive/refs/tags/0.13.0.tar.gz"
  sha256 "649b2bcdc5663c2adbcd6cb8facd2244adeb7ace14cb7b2e6bc59e33b4f4487e"
  license "CC0-1.0"
  head "https://github.com/terror/just-lsp.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/just-lsp --version")
  end
end
