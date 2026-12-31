# repo: cookie-use
cask "cookie-use-app" do
  version "@VERSION@"
  sha256 "@SHA256:CookieUse.dmg@"

  url "https://github.com/leeguooooo/cookie-use/releases/download/v#{version}/CookieUse.dmg"
  name "Cookie Use"
  desc "Manages logged-in website sessions kept by cookie-use"
  homepage "https://github.com/leeguooooo/cookie-use"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "CookieUse.app"

  uninstall quit: "com.cookieuse.app"

  zap trash: "~/Library/Preferences/com.cookieuse.app.plist"
end
