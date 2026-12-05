cask "emoji" do
  version "1.0.1"
  sha256 "c85218cc70c23d8175b77f888e37ccacfff9d05785a63fe18a45529ee7e17a61"

  url "https://github.com/alexandernygard/emoji/releases/download/v#{version}/Emoji.zip"
  name "Emoji"
  desc "Native menu bar emoji picker with search and keyboard navigation"
  homepage "https://github.com/alexandernygard/emoji"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Emoji.app"

  uninstall quit: "com.nyggis.emoji"
end
