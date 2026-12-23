cask "dockyard" do
  version "0.1.6"
  sha256 "d909b1bb43b2695ae67a1b5a32e82eb72ebc7dbcd6cadcc67e08b5ec31ebaf72"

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
