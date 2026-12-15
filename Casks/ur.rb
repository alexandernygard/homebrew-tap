cask "ur" do
  version "2.0.2"
  sha256 "c323b21bbeae96700fc8281b7ea91a312f1420395634d8158d7142790443c565"

  url "https://github.com/alexandernygard/ur/releases/download/v#{version}/Ur.zip"
  name "Ur"
  desc "Keyboard-first time tracker for the work day"
  homepage "https://github.com/alexandernygard/ur"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ur.app"

  uninstall quit: "no.nygard.ur"

  zap trash: [
    "~/Library/Application Support/Ur",
    "~/Library/Caches/no.nygard.ur",
    "~/Library/Preferences/no.nygard.ur.plist",
    "~/Library/Saved Application State/no.nygard.ur.savedState",
    "~/Library/WebKit/no.nygard.ur",
  ]
end
