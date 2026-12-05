cask "dockyard" do
  version "0.1.4"
  sha256 "ec752b36c99807de230888a88a64206055a09f8baacece491095a4bd9dee1e50"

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
