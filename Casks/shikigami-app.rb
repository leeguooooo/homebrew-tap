cask "shikigami-app" do
  version "0.51.0"
  sha256 "e3b6000099342f86e57e5946e3d154922c0c9feaf2cbae1f167cc838407c98ba"

  url "https://github.com/leeguooooo/shikigami/releases/download/app-v#{version}/shikigami-#{version}.dmg"
  name "Shikigami"
  desc "Shows and controls Shikigami, which answers your chats while you are away"
  homepage "https://github.com/leeguooooo/shikigami"

  auto_updates true
  depends_on formula: "leeguooooo/tap/shikigami"
  depends_on macos: :ventura

  app "Shikigami.app"

  uninstall quit: "com.leeguooooo.shikigami.app"

  # Chats and records are in ~/.shikigami. They belong to the command and stay.
  zap trash: [
    "~/Library/Application Support/Shikigami",
    "~/Library/Logs/Shikigami",
    "~/Library/Preferences/com.leeguooooo.shikigami.app.plist",
    "~/Library/Saved Application State/com.leeguooooo.shikigami.app.savedState",
  ]

  caveats <<~EOS
    Open Shikigami and press Start.
    打开「式神」，点「开始」。
  EOS
end
