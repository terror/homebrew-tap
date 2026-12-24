class Ichor < Formula
  desc "JavaScript engine written in Blood"
  homepage "https://github.com/terror/ichor"
  license "CC0-1.0"

  on_macos do
    on_arm do
      url "https://github.com/terror/ichor/releases/download/0.2.0/ichor-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6ee3998984de694ebc92bb06d11af0a73c8a23670a604789fb9061d308e307d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/terror/ichor/releases/download/0.2.0/ichor-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a665db00d7bad1bf8f505330aea7f5d05e65211178df432f1bf9f63f8e966e18"
    end

    on_intel do
      url "https://github.com/terror/ichor/releases/download/0.2.0/ichor-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3981995fa809e18d39477d72823e28c810edac2150026d8b2962ed768611e64"
    end
  end

  def install
    bin.install "ichor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ichor --version")
  end
end
