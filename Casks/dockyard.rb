cask "dockyard" do
  version "0.1.7"
  sha256 "a9d99acede5d042db5dd5671c029f9dea54798fad836ac06d2c9c3225e79a54b"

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
