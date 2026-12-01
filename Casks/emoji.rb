cask "emoji" do
  version "1.0.0"
  sha256 "b59dd6c535cdd9f88175dfc9783ffc8759b7014d09fc375c5813ca16951306f4"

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
