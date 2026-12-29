cask "puhe" do
  version "2026.12.7"
  sha256 "ce74e2899b442e0a88dd03320526b42b75038e5dadd2512745b212003bb36cac"

  url "https://github.com/digiveljet/Puhe/releases/download/v#{version}/Puhe-#{version}.dmg"
  name "Puhe"
  desc "Push-to-talk dictation with on-device speech recognition"
  homepage "https://puhe.kivivuori.fi/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Puhe.app"

  uninstall quit: "com.digiveljet.puhe"

  zap trash: [
    "~/Library/Application Support/Puhe",
    "~/Library/Caches/com.digiveljet.puhe",
    "~/Library/HTTPStorages/com.digiveljet.puhe",
    "~/Library/HTTPStorages/com.digiveljet.puhe.binarycookies",
    "~/Library/Preferences/com.digiveljet.puhe.plist",
  ]
end
