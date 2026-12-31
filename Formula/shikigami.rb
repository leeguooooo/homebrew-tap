class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.95.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.95.0/shikigami-darwin-arm64.tar.gz"
      sha256 "98e5221e70767ffc7999bc3ffe6393c787deb8171d5c3c0464ac330218d9e323"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.95.0/shikigami-darwin-x64.tar.gz"
      sha256 "183604d4f7ad32950d6e542237b0a7e5873a4e05f7ed159de40a7df40171a68f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.95.0/shikigami-linux-arm64.tar.gz"
      sha256 "f39d6fe4b2db03c121e049e7763ba2aae885d2b1edcb4392611211dfeae079ca"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.95.0/shikigami-linux-x64.tar.gz"
      sha256 "cd04e4db530be0c86422fa1f9109156ce1471d139918ee056e0a5fd98cd6bf33"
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
