cask "nagi" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "5d69ed66b7cf36c44bf29f905b269c23a3971bd50c9072360c6e6a98949dd626",
         intel: "892a84b5680535955d7d66edf7f511827691b943e52139c267483370bf195813"

  url "https://github.com/terror/nagi/releases/download/#{version}/nagi-#{version}-#{arch}-apple-darwin.dmg"
  name "Nagi"
  desc "Native note taking application"
  homepage "https://github.com/terror/nagi"

  auto_updates true
  depends_on macos: :ventura

  app "Nagi.app"
  binary "#{appdir}/Nagi.app/Contents/MacOS/nagi"

  uninstall quit: "io.github.terror.nagi"

  zap trash: [
    "~/Library/Application Support/nagi",
    "~/Library/Caches/io.github.terror.nagi",
    "~/Library/Saved Application State/io.github.terror.nagi.savedState",
  ]

  caveats <<~EOS
    Nagi is not signed with an Apple Developer ID, so macOS blocks it the first
    time you open it after an install or upgrade. To allow it, open Nagi, then go
    to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
