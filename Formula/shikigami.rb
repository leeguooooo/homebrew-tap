class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.89.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.2/shikigami-darwin-arm64.tar.gz"
      sha256 "246f29f04c29d4b448bf3641892e508917676ec44e2f3d4090edcacec66964fd"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.2/shikigami-darwin-x64.tar.gz"
      sha256 "90f33b5c75027ba537d37569ba052b4b4d48461daa0d2e56287eb268cbb2a396"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.2/shikigami-linux-arm64.tar.gz"
      sha256 "05aeca0ac27da83c95d026f3244b7924a5f9a5b465630a4ebef9c6ed73fa1203"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.2/shikigami-linux-x64.tar.gz"
      sha256 "35224788411d9cec765c046e2c5635ace367709ec9f028f4b63103605c982b4c"
    end
  end

  def install
    bin.install "shikigami"
    bin.install_symlink "shikigami" => "shiki"
  end

  def caveats
    if OS.mac?
      return if (HOMEBREW_PREFIX/"Caskroom/shikigami-app").exist?

      return <<~EOS
        The Mac app, if you did not name it too:
          brew install --cask --adopt leeguooooo/tap/shikigami-app
      EOS
    end

    <<~EOS
      Teach Claude Code, Codex and Pi to use it:
        shikigami skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shikigami --version")
  end
end
