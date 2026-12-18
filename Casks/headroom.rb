cask "headroom" do
  version "1.7.0"
  sha256 "65a180e2d08b0c362332175b037b9906942d36f4c19a829fdcfb913ce3899515"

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
