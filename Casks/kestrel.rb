cask "kestrel" do
  version "0.3.0"
  sha256 "681fda829bd4dacc65a4ba6851c7e8180196903ea302ccb5f779e58360d9272d"

  url "https://github.com/alexandernygard/kestrel/releases/download/v#{version}/Kestrel.zip"
  name "Kestrel"
  desc "Desktop agent that operates apps using vision models"
  homepage "https://github.com/alexandernygard/kestrel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Kestrel.app"

  uninstall quit: "com.nyggis.kestrel"

  zap trash: [
    "~/Library/Logs/Kestrel",
    "~/Library/Preferences/com.nyggis.kestrel.plist",
  ]
end
