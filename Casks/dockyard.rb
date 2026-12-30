cask "dockyard" do
  version "0.1.8"
  sha256 "a6954f0485ad0ee941705d08b6340f06e3c29db917dae5b4e4d8f5d4bf658050"

  url "https://github.com/alexandernygard/dockyard/releases/download/v#{version}/Dockyard.zip"
  name "Dockyard"
  desc "Build, test, sign and release apps across monorepo branches"
  homepage "https://github.com/alexandernygard/dockyard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dockyard.app"

  uninstall quit: "com.nyggis.dockyard"

  zap trash: [
    "~/Library/Application Support/Dockyard",
    "~/Library/Caches/com.nyggis.dockyard",
    "~/Library/Preferences/com.nyggis.dockyard.plist",
    "~/Library/Saved Application State/com.nyggis.dockyard.savedState",
    "~/Library/WebKit/com.nyggis.dockyard",
  ]
end
