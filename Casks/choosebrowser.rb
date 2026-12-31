cask "choosebrowser" do
  version "0.2.7"
  sha256 "12fa943be9f6e2d2db3200f270c228e9fd67f594a284b84bdb0fea84b3c6e341"

  url "https://github.com/leeguooooo/choosebrowser/releases/download/v#{version}/ChooseBrowser.dmg"
  name "ChooseBrowser"
  desc "Opens each link in the browser and profile you choose"
  homepage "https://github.com/leeguooooo/choosebrowser"

  depends_on macos: :tahoe

  app "ChooseBrowser.app"

  uninstall quit: "com.choosebrowser.app"

  zap trash: "~/Library/Preferences/com.choosebrowser.app.plist"
end
