cask "riptide" do
  version "1.0.0"
  sha256 "28b50b20c2969245230886a5fd4402b2098931976457a91952cd09ead20215a6"

  url "https://github.com/ivansandev/riptide/releases/download/v#{version}/Riptide-#{version}.dmg"
  name "Riptide"
  desc "Native settings, smooth scrolling and gestures for the Attack Shark R1 mouse"
  homepage "https://github.com/ivansandev/riptide"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Riptide.app"
  binary "#{appdir}/Riptide.app/Contents/MacOS/riptidectl"

  zap trash: [
    "~/Library/Caches/io.github.ivansandev.riptide",
    "~/Library/HTTPStorages/io.github.ivansandev.riptide",
    "~/Library/Preferences/io.github.ivansandev.riptide.plist",
  ]
end
