cask "puhu" do
  version "2026.12.9"
  sha256 "41a87d286d535394bc78f42a53b8f97455c6a4ae22f9dc694f412bb0d951ac48"

  url "https://github.com/digiveljet/Puhu/releases/download/v#{version}/Puhu-#{version}.dmg"
  name "Puhu"
  desc "Push-to-talk dictation with on-device speech recognition"
  homepage "https://puhu.kivivuori.fi/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Puhu.app"

  uninstall quit: "com.digiveljet.puhu"

  zap trash: [
    "~/Library/Application Support/Puhu",
    "~/Library/Caches/com.digiveljet.puhu",
    "~/Library/HTTPStorages/com.digiveljet.puhu",
    "~/Library/HTTPStorages/com.digiveljet.puhu.binarycookies",
    "~/Library/Preferences/com.digiveljet.puhu.plist",
  ]
end
