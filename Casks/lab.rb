cask "lab" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "5941793edb971ba615c59e3abcd54781bced7358b6e25c0fe2122c137298d654",
         intel: "b89c06fff7efaed18722b449111bba2cc690d72d17f2361f844c58082c169389"

  url "https://github.com/terror/lab/releases/download/#{version}/lab-#{version}-#{arch}-apple-darwin.dmg"
  name "Lab"
  desc "Durable agent orchestrator"
  homepage "https://github.com/terror/lab"

  auto_updates true
  depends_on macos: :ventura

  app "Lab.app"

  uninstall quit: "com.scalzulli.lab.desktop"

  zap trash: [
    "~/Library/Application Support/com.scalzulli.lab.desktop",
    "~/Library/Caches/com.scalzulli.lab.desktop",
    "~/Library/HTTPStorages/com.scalzulli.lab.desktop",
    "~/Library/Preferences/com.scalzulli.lab.desktop.plist",
    "~/Library/Saved Application State/com.scalzulli.lab.desktop.savedState",
    "~/Library/WebKit/com.scalzulli.lab.desktop",
  ]

  caveats <<~EOS
    Lab is not signed with an Apple Developer ID, so macOS blocks it the first
    time you open it. To allow it, open Lab, then go
    to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
