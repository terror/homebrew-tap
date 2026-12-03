class Pulse < Formula
  desc "Terminal audio spectrum visualizer"
  homepage "https://github.com/terror/pulse"
  url "https://github.com/terror/pulse/archive/refs/tags/0.1.0.tar.gz"
  sha256 "9b40a928cc9c23fbe67d826c52ac516195830a72b0bf8351e4d4fc74f2e7436d"
  license "CC0-1.0"
  head "https://github.com/terror/pulse.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pulse --version")
  end
end
