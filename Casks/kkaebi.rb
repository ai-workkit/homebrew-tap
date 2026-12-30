cask "kkaebi" do
  version "0.141.1"
  sha256 "6bfb0b0244fe9383eb5a5507ae07841fad6e6ab6a39a61b12f376b61b8139443"

  url "https://github.com/ai-workkit/kkaebi/releases/download/v#{version}/Kkaebi-#{version}.dmg"
  name "Kkaebi"
  name "깨비"
  desc "Terminal emulator with reliable Korean input"
  homepage "https://github.com/ai-workkit/kkaebi"

  livecheck do
    url :url
    strategy :github_latest
  end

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
