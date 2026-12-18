cask "meridian" do
  version "0.10.0"
  sha256 "e6f8a39f5981f5bcf0ae5939f16bc3b5196c23d1b189d094f2506dfcf8d0fee9"

  url "https://github.com/BioInfo/meridian-releases/releases/download/v#{version}/Meridian-#{version}.dmg"
  name "Meridian"
  desc "File manager with Markdown notes and an AI panel"
  homepage "https://github.com/BioInfo/meridian-releases"

  livecheck do
    url "https://github.com/BioInfo/meridian-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Meridian.app"

  zap trash: [
    "~/Library/Application Support/io.github.bioinfo.meridian*",
    "~/Library/Application Support/Meridian Tour",
    "~/Library/Application Support/Meridian",
    "~/Library/Caches/io.github.bioinfo.meridian",
    "~/Library/HTTPStorages/io.github.bioinfo.meridian",
    "~/Library/Preferences/io.github.bioinfo.meridian.plist",
    "~/Library/Saved Application State/io.github.bioinfo.meridian.savedState",
  ]
end
