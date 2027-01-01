cask "lab" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.17.0"
  sha256 arm:   "073f802dad374e98854aa6725c3477ff22fa9549897ce3be8ec4aa5ed13739ab",
         intel: "daf3ac2ff5ef8a5ea5067bbfe5baf6b3a26bb913063cecd39a58fd0c982d858a"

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
