cask "choosebrowser" do
  version "0.2.8"
  sha256 "932ec54032790a4d08f831257171b7f08c125c819bfe4e5615f46266c0959f31"

  url "https://github.com/leeguooooo/choosebrowser/releases/download/v#{version}/ChooseBrowser.dmg"
  name "ChooseBrowser"
  desc "Opens each link in the browser and profile you choose"
  homepage "https://github.com/leeguooooo/choosebrowser"

  depends_on macos: :tahoe

  app "ChooseBrowser.app"

  uninstall quit: "com.choosebrowser.app"

  zap trash: "~/Library/Preferences/com.choosebrowser.app.plist"
end
