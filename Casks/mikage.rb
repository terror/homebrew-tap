cask "mikage" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "5109c8bb8ca77fbb85d8bae5cc8d25d5ce2eeed77e7fa2a0cacbf3aa2c0d312b",
         intel: "3970ed95d8c67552229dca5bb35e445a28faa06d0ae960c552b2f192f006b3aa"

  url "https://github.com/terror/mikage/releases/download/#{version}/mikage-#{version}-#{arch}-apple-darwin.dmg"
  name "Mikage"
  desc "Native control plane for coding agents"
  homepage "https://github.com/terror/mikage"

  depends_on macos: :ventura

  app "Mikage.app"
  binary "#{appdir}/Mikage.app/Contents/MacOS/mikage"

  uninstall quit: "io.github.terror.mikage"

  zap trash: [
    "~/Library/Application Support/mikage",
    "~/Library/Saved Application State/io.github.terror.mikage.savedState",
  ]

  caveats <<~EOS
    Mikage is not signed with an Apple Developer ID, so macOS blocks it the first
    time you open it after an install or upgrade. To allow it, open Mikage, then go
    to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
