cask "mikage" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "c3157485886ad414af8ef59e0c3a0ef8c421d6eb413ae4b3670819debda6f700",
         intel: "edbd44de78c769fb805d4ef93e128583e01890f5e06499d3db2982bc587f4f44"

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
