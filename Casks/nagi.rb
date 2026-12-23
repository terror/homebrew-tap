cask "nagi" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "fc5fbc03a849ff1f5dcfaebd00131cb0a7abfd63878edc6691d78a8ac948d823",
         intel: "b6a53fb844e663c5a937a3db9e3c6756383ea6a8d4397f4bc5ec4d9cb38beb36"

  url "https://github.com/terror/nagi/releases/download/#{version}/nagi-#{version}-#{arch}-apple-darwin.dmg"
  name "Nagi"
  desc "Native note taking application"
  homepage "https://github.com/terror/nagi"

  depends_on macos: :ventura

  app "Nagi.app"
  binary "#{appdir}/Nagi.app/Contents/MacOS/nagi"

  uninstall quit: "io.github.terror.nagi"

  zap trash: [
    "~/Library/Application Support/nagi",
    "~/Library/Saved Application State/io.github.terror.nagi.savedState",
  ]

  caveats <<~EOS
    Nagi is not signed with an Apple Developer ID, so macOS blocks it the first
    time you open it after an install or upgrade. To allow it, open Nagi, then go
    to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
