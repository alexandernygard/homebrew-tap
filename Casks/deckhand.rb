cask "deckhand" do
  version "0.1.0"
  sha256 "7681ccddc98dc19857ed05db8ef09ddc4ad775c0385ad8e81c1a132a8c44bf40"

  url "https://github.com/alexandernygard/deckhand/releases/download/v#{version}/Deckhand.zip"
  name "Deckhand"
  desc "Make PowerPoint decks with an agent on your company template"
  homepage "https://github.com/alexandernygard/deckhand"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Deckhand.app"

  uninstall quit: "com.nyggis.deckhand"

  zap trash: [
    "~/Library/Application Support/com.nyggis.deckhand",
    "~/Library/Caches/com.nyggis.deckhand",
    "~/Library/Preferences/com.nyggis.deckhand.plist",
    "~/Library/Saved Application State/com.nyggis.deckhand.savedState",
    "~/Library/WebKit/com.nyggis.deckhand",
  ]
end
