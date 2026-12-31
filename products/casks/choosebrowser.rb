# repo: choosebrowser
cask "choosebrowser" do
  version "@VERSION@"
  sha256 "@SHA256:ChooseBrowser.dmg@"

  url "https://github.com/leeguooooo/choosebrowser/releases/download/v#{version}/ChooseBrowser.dmg"
  name "ChooseBrowser"
  desc "Opens each link in the browser and profile you choose"
  homepage "https://github.com/leeguooooo/choosebrowser"

  depends_on macos: :tahoe

  app "ChooseBrowser.app"

  uninstall quit: "com.choosebrowser.app"

  zap trash: "~/Library/Preferences/com.choosebrowser.app.plist"
end
