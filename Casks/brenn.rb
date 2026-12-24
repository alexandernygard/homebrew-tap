cask "brenn" do
  version "1.0.0"
  sha256 "6dde40a1afebb633ec8ce1c73a4a52cc7094f1ccece8a9bbaf655a707417365b"

  url "https://github.com/alexandernygard/brenn/releases/download/v#{version}/Brenn.zip"
  name "Brenn"
  desc "Burn Lytt music and Kino films to CD, DVD, and Blu-ray"
  homepage "https://github.com/alexandernygard/brenn"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Brenn.app"

  uninstall quit: "com.nyggis.brenn"

  zap trash: [
    "~/Library/Caches/com.nyggis.brenn",
    "~/Library/Preferences/com.nyggis.brenn.plist",
  ]
end
