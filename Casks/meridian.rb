cask "meridian" do
  version "0.9.4"
  sha256 "2489207d782fb09b0e05971a6831d4e13b20cd2c8e1cbe990848c7ff38281166"

  url "https://github.com/BioInfo/meridian-releases/releases/download/v#{version}/Meridian-#{version}.dmg"
  name "Meridian"
  desc "File manager with Markdown notes and an AI panel"
  homepage "https://github.com/BioInfo/meridian-releases"

  livecheck do
    url "https://github.com/BioInfo/meridian-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :golden_gate"

  app "Meridian.app"

  zap trash: [
    "~/Library/Application Support/io.github.bioinfo.meridian*",
    "~/Library/Application Support/Meridian",
    "~/Library/Application Support/Meridian Tour",
    "~/Library/Caches/io.github.bioinfo.meridian",
    "~/Library/HTTPStorages/io.github.bioinfo.meridian",
    "~/Library/Preferences/io.github.bioinfo.meridian.plist",
    "~/Library/Saved Application State/io.github.bioinfo.meridian.savedState",
  ]
end
