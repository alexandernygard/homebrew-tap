cask "deckhand" do
  version "0.1.1"
  sha256 "55871830ee11ff9335cdb57266a6bb6f9dbf98834ae5427fd8394cd5e33a7070"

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
