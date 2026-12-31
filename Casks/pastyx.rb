cask "pastyx" do
  version "0.7.6"
  sha256 "5729b1b94a82047d373a2477c45d911f3c33a3c4299c3330182864567728df71"

  url "https://github.com/leeguooooo/pastyx/releases/download/v#{version}/Pastyx.dmg"
  name "Pastyx"
  desc "Clipboard history"
  homepage "https://github.com/leeguooooo/pastyx"

  depends_on macos: :sonoma

  app "Pastyx.app"

  uninstall quit: "com.paste.native"

  zap trash: "~/Library/Preferences/com.paste.native.plist"
end
