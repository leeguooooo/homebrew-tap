class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.90.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.90.0/shikigami-darwin-arm64.tar.gz"
      sha256 "151f2da3de57a3b621cf8bb574acc9de2aa3aaaf194a3242ea92803d742f3cee"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.90.0/shikigami-darwin-x64.tar.gz"
      sha256 "d1d237b359afbcd76c416d368bff3bd70b5a6ba9e3e7bdb4e1f4f9f21f3dc9f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.90.0/shikigami-linux-arm64.tar.gz"
      sha256 "ae0539797da49d4b6d4dd9d49cc15dd15932ce09c7d8605c50113dab33a0af46"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.90.0/shikigami-linux-x64.tar.gz"
      sha256 "d69107ac0b1cf9ca56f6c46ee4b4cf367aa20ce387b5de6f4fd1bbb9ab8d9d31"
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
