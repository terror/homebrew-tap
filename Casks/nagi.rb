cask "nagi" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "739c11e4eb462a0900946c8d09a21edf6f288e15677c71163f88dd4f1763ee9c",
         intel: "0ee525163808ec863b14fb0557b77e654c9967080e88f93c5623607cd1b4a4f6"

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
