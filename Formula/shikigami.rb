class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.97.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.97.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "e243370ee3b2387662001bddf3218feb6b5ac8d258f411809fda0e5cb293f5ed"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.97.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "6a1c8736f167857d53cd469408b18782ca390d2b16aae6da365ebb68e92ef3ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.97.0/shikigami-linux-arm64.tar.gz"
      sha256 "e28f6a89e8532d8b7c6f4d7d45ae0fa28fb2c6cab974c68e8f45f721668f5104"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.97.0/shikigami-linux-x64.tar.gz"
      sha256 "121e27099a3dfc473b7d4dfa69226b551c382dd16f8b62f0852c3087de0a88a0"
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
