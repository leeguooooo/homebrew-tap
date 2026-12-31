cask "profile-use-app" do
  version "0.5.0"
  sha256 "acf63525a764bdf9a13d7af3fc56f1ab4646eee2ac2f377a67618b05d7194eff"

  url "https://github.com/leeguooooo/profile-use/releases/download/v#{version}/ProfileUse.dmg"
  name "Profile Use"
  desc "Keeps your personal details for filling in forms"
  homepage "https://github.com/leeguooooo/profile-use"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ProfileUse.app"

  uninstall quit: "com.profileuse.app"

  zap trash: "~/Library/Preferences/com.profileuse.app.plist"
end
