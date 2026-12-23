class Ichor < Formula
  desc "JavaScript engine written in Blood"
  homepage "https://github.com/terror/ichor"
  license "CC0-1.0"

  on_macos do
    on_arm do
      url "https://github.com/terror/ichor/releases/download/0.1.0/ichor-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c261457c4ec8c729f310fed0fd21dd0868665796be08bcb007795afca6541256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/terror/ichor/releases/download/0.1.0/ichor-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a97ab4d7aea965c35faecf46e777ef21ecd4dfaa00ef8d912b141df04665368"
    end

    on_intel do
      url "https://github.com/terror/ichor/releases/download/0.1.0/ichor-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4104862fb9623c69d30a3fd77927c075ac01fd8e8c8bd174747387bf8199d86"
    end
  end

  def install
    bin.install "ichor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ichor --version")
  end
end
