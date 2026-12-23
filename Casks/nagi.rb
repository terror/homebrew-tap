cask "nagi" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "0b473fe485d510249b9949f4b24fed2f794937b4a59ab9e9424eccf4d3564a8d",
         intel: "4f8960531ce3530f44a385a9a978664839d71fa160847c7f57c81f82ec967acf"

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
