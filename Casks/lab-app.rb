cask "lab-app" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "5a8ad6a0f1082c595d822935262f724882c5465ef0923971dd7922f4f7b93116",
         intel: "0c9eff5bf5bb1a1cac37714793ffad3d4149054a4976bc0e02c570e3eb18f372"

  url "https://github.com/terror/lab/releases/download/#{version}/lab-#{version}-#{arch}-apple-darwin.dmg"
  name "Lab"
  desc "Durable agent orchestrator"
  homepage "https://github.com/terror/lab"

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
    time you open it after an install or upgrade. To allow it, open Lab, then go
    to System Settings > Privacy & Security and click Open Anyway.
  EOS
end
