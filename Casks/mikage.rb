cask "mikage" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "bf3b602d6acc38dce1c1f9f3b8da9de97892b1bde2f0ee67911f5674645be3e7",
         intel: "f2b3d212f0dd8466b9ee38580b4d5e745b9f70a4770addc6cbf9d2fcb4dfc97e"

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
