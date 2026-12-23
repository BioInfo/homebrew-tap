cask "meridian" do
  version "1.0.0"
  sha256 "2cb0486707f63f7ca1b5b92c093f56a94259f550056bed4150c284b5406f1b95"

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
