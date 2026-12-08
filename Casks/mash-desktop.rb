cask "mash-desktop" do
  version "0.4.1"
  sha256 "0030022c54146ec89e32d209866e0a949a8895bc17871f2e3b7ea75d6dd489ef"

  url "https://github.com/mashhq/mash/releases/download/v#{version}/mash-desktop-macos-arm64.dmg"
  name "Mash"
  desc "Search past coding-agent chats in a desktop app"
  homepage "https://getmash.io/"

  depends_on arch: :arm64
  depends_on :macos

  app "Mash.app"

  # Only the app's own files. Indexed history lives in ~/.mash, which the
  # command-line tools share, so uninstalling the app never removes it.
  zap trash: [
    "~/Library/Application Support/io.getmash.desktop",
    "~/Library/Caches/io.getmash.desktop",
    "~/Library/HTTPStorages/io.getmash.desktop",
    "~/Library/Preferences/io.getmash.desktop.plist",
    "~/Library/Saved Application State/io.getmash.desktop.savedState",
    "~/Library/WebKit/io.getmash.desktop",
  ]
end
