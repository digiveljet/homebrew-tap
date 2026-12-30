cask "puhe" do
  version "2026.12.8"
  sha256 "da5c12302606b78911d33fadb23a6c806f2dd2f3e9d90439ed999c01ab94b214"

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
