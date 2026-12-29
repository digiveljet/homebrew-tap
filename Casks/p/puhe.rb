cask "puhe" do
  version "2026.12.6"
  sha256 "05fb0e6b02f0882e4bd0f5e176af28b1875f574b772d053e6240177f9ec04f3c"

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
