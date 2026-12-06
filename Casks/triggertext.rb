cask "triggertext" do
  version "1.0"
  sha256 "adae56ec9cd48d2dc8cd69553d33bf3cc06ca89b4eacd73b8cf11b411b05d498"

  url "https://download.triggertext.app/TriggerText-#{version}.dmg"
  name "TriggerText"
  desc "Menu bar app that types your text when you press a shortcut"
  homepage "https://triggertext.app/"

  livecheck do
    url "https://triggertext.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "TriggerText.app"

  uninstall quit: "app.triggertext.macos"

  zap trash: [
    "~/Library/Application Support/TriggerText",
    "~/Library/Caches/app.triggertext.macos",
    "~/Library/HTTPStorages/app.triggertext.macos",
    "~/Library/Preferences/app.triggertext.macos.plist",
    "~/Library/Saved Application State/app.triggertext.macos.savedState",
  ]
end
