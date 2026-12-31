# repo: pastyx
cask "pastyx" do
  version "@VERSION@"
  sha256 "@SHA256:Pastyx.dmg@"

  url "https://github.com/leeguooooo/pastyx/releases/download/v#{version}/Pastyx.dmg"
  name "Pastyx"
  desc "Clipboard history"
  homepage "https://github.com/leeguooooo/pastyx"

  depends_on macos: :sonoma

  app "Pastyx.app"

  uninstall quit: "com.paste.native"

  zap trash: "~/Library/Preferences/com.paste.native.plist"
end
