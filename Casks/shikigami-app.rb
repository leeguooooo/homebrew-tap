cask "shikigami-app" do
  version "0.30.1"
  sha256 "7b0790759f5cbcf26ed20e55f4400736558aa34df7df4f7f6fd8d8a522a78d51"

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
