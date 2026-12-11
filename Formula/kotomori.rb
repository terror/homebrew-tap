class Kotomori < Formula
  desc "Coding agent focused on performance and simplicity"
  homepage "https://github.com/terror/kotomori"
  url "https://github.com/terror/kotomori/archive/refs/tags/0.4.2.tar.gz"
  sha256 "55a209c8761267a255de474a29db87fbb2ccbd49dcb68781dc03157492314d23"
  license "CC0-1.0"
  head "https://github.com/terror/kotomori.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kotomori --version")
  end
end
