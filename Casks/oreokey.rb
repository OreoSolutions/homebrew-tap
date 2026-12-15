cask "oreokey" do
  version "0.10.2"
  sha256 "9536d0295039903f33426d4f7678bc360424535fbe097595ad2bca1a867feb01"

  url "https://github.com/OreoSolutions/oreokey/releases/download/v#{version}/OreoKey.dmg"
  name "OreoKey"
  desc "Vietnamese input method (Telex/VNI) with anti-flicker text replacement"
  homepage "https://oreokey.vercel.app"

  livecheck do
    url "https://raw.githubusercontent.com/OreoSolutions/oreokey/main/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "OreoKey.app"

  uninstall quit: "com.oreosolutions.oreokey"

  zap trash: [
    "~/Library/Application Support/OreoKey",
    "~/Library/Caches/com.oreosolutions.oreokey",
    "~/Library/HTTPStorages/com.oreosolutions.oreokey",
    "~/Library/Preferences/com.oreosolutions.oreokey.plist",
  ]
end
