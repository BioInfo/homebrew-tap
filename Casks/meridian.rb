cask "meridian" do
  version "0.9.6"
  sha256 "e5e8743278781708e015c0495d693183dceecf84a2f1dc57d81ce0320e6edcd6"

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
