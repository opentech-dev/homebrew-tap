cask "tesseract-ai" do
  arch arm: "-arm64"

  version "0.12.15"
  sha256 arm:   "40bda42aab80adf1ea43e5d9265576836b0773218e44a82ff913fcf703116d92",
         intel: "4adcc4de0af1d8e6854a665b5d6190b072941a2b92b0ba2227ecf2b3d41f04d8"

  url "https://github.com/opentech-dev/tesseract-release/releases/download/v#{version}/Tesseract-#{version}#{arch}.dmg"
  name "Tesseract"
  desc "Desktop AI that operates your computer and hands back finished work"
  homepage "https://tesseract.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; brew does not need to.
  auto_updates true
  depends_on macos: :monterey

  app "Tesseract.app"

  # Conversations and settings in ~/.tesseract are left alone: the command-line agent uses them too.
  zap trash: [
    "~/Library/Application Support/Tesseract",
    "~/Library/Caches/dev.tesseract.app",
    "~/Library/Caches/dev.tesseract.app.ShipIt",
    "~/Library/Logs/Tesseract",
    "~/Library/Preferences/dev.tesseract.app.plist",
    "~/Library/Saved Application State/dev.tesseract.app.savedState",
  ]
end
