cask "headroom" do
  version "1.6.9"
  sha256 "be70be2eb340c0242ed3f4438aca507f7f88807da54762d71565d66c68e45027"

  url "https://github.com/BioInfo/headroom/releases/download/v#{version}/Headroom-#{version}.zip"
  name "Headroom"
  desc "Menu bar gauge for AI coding subscription usage"
  homepage "https://github.com/BioInfo/headroom"

  livecheck do
    url "https://raw.githubusercontent.com/BioInfo/headroom/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Headroom.app"

  zap trash: [
    "~/Library/Application Support/Headroom",
    "~/Library/Caches/io.rundatarun.headroom",
    "~/Library/HTTPStorages/io.rundatarun.headroom",
    "~/Library/HTTPStorages/io.rundatarun.headroom.binarycookies",
    "~/Library/Preferences/io.rundatarun.headroom.plist",
  ]
end
