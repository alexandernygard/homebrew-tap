cask "pdf-extractor" do
  version "0.1.0"
  sha256 "74795fb8f7b356a0fbc9b7633d371caa8403727077bbe89afddc097b5ac31cdc"

  url "https://github.com/alexandernygard/pdf-extractor/releases/download/v#{version}/PDF-Extractor.zip"
  name "PDF Extractor"
  desc "Local document workbench for extracting text, tables and images"
  homepage "https://github.com/alexandernygard/pdf-extractor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PDF Extractor.app"

  uninstall quit: "com.nyggis.pdf-extractor"

  zap trash: [
    "~/Library/Application Support/com.nyggis.pdf-extractor",
    "~/Library/Caches/com.nyggis.pdf-extractor",
    "~/Library/Preferences/com.nyggis.pdf-extractor.plist",
    "~/Library/Saved Application State/com.nyggis.pdf-extractor.savedState",
    "~/Library/WebKit/com.nyggis.pdf-extractor",
  ]
end
