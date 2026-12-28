cask "wiggle" do
  version "1.0.0"
  sha256 "91adf0ca732db195081375aa501be9cddee498b16532154d5c244274069fdccb"

  url "https://github.com/alexandernygard/wiggle/releases/download/v#{version}/Wiggle.zip"
  name "Wiggle"
  desc "Menu bar utility for small, periodic pointer movements"
  homepage "https://github.com/alexandernygard/wiggle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Wiggle.app"

  uninstall quit: "com.nyggis.wiggle"

  zap trash: "~/Library/Preferences/com.nyggis.wiggle.plist"
end
