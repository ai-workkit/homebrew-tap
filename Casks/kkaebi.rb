cask "kkaebi" do
  version "0.142.0"
  sha256 "555cc843414bc638ab1e8d719bb628f02b611ad6cd34697c222fa3adead299cf"

  url "https://github.com/ai-workkit/kkaebi/releases/download/v#{version}/Kkaebi-#{version}.dmg"
  name "Kkaebi"
  name "깨비"
  desc "Terminal emulator with reliable Korean input"
  homepage "https://github.com/ai-workkit/kkaebi"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kkaebi.app"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/kkaebi"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/btctl"
  binary "#{appdir}/Kkaebi.app/Contents/Resources/kkaebi-setup"

  zap trash: [
    "~/.config/kkaebi",
    "~/Library/Application Support/kkaebi",
    "~/Library/Caches/com.dj258255.kkaebi",
    "~/Library/HTTPStorages/com.dj258255.kkaebi",
    "~/Library/Preferences/com.dj258255.kkaebi.plist",
    "~/Library/Saved Application State/com.dj258255.kkaebi.savedState",
  ]
end
