cask "lab" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "498738e90b38438fc064211da844966b725ac4090194551073d68f609fe94503",
         intel: "327f1eb2e8f4cb136e54a0deb56df7c974907198e68fc62db4bdbb68251d9997"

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
