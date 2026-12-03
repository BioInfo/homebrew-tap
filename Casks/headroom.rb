cask "headroom" do
  version "1.6.10"
  sha256 "3a5181f8a47ba97bf9a89969cf0b2ffccec58ec57c6e83471016b08f477fd0ad"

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
