cask "lab" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "ab8a50c5717a8685d77fbfa09ffd5f8abdd7870c324ce4d323329b6a3fd7a52c",
         intel: "d67cc46fe5284038fe8a135f9f60d61e4f9af041343e28d7587726556b81b930"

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
