cask "nagi" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "49fa82c59c9e8aa333c299ed0dc68f4a9e2846079c88453ef7dc825212377250",
         intel: "0c632e9d766f3cd1b3a4ac87863ce93d7994b5be6de1bcbf56952897ed733b4f"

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
