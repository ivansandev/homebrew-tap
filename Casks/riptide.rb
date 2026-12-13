cask "riptide" do
  version "1.0.1"
  sha256 "d47555a0b8266d7bce2e8cdfdf1335d5fe356320f1adbbe4666ebe3dba1514b9"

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
