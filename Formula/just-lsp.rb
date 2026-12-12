class JustLsp < Formula
  desc "Language server for just"
  homepage "https://github.com/terror/just-lsp"
  url "https://github.com/terror/just-lsp/archive/refs/tags/0.13.1.tar.gz"
  sha256 "8666a14a2b382c64e4fac9fe1d7cf4338fc456b2ce28194efea423f454572e2a"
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
