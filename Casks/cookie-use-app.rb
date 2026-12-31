cask "cookie-use-app" do
  version "0.11.10"
  sha256 "3f7dc8df6066aa14d275657d1bebd72bdb960c165cf8161b7fd4528756f0fc3e"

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
