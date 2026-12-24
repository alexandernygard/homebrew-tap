cask "ur" do
  version "2.0.3"
  sha256 "ac997387c2a79b6ad6729ad6ff36411930bac35a2191ce3242cc7ec721f9986a"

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
