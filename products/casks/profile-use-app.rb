# repo: profile-use
cask "profile-use-app" do
  version "@VERSION@"
  sha256 "@SHA256:ProfileUse.dmg@"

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
