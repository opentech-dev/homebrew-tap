cask "tesseract-ai" do
  arch arm: "-arm64"

  version "0.12.13"
  sha256 arm:   "b00054d11d8937e88bea3c7b6f60e7d818c3116e55502efb723832eec0f6a71a",
         intel: "5374c1296a286c67c468ad2a01968e443d478174ac603445a9d629ffccc78188"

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
