class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.94.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.94.0/shikigami-darwin-arm64.tar.gz"
      sha256 "19e4acf097e6178ddbd8a39281b8f3e7d5bf772e670e5ba059cdd36094d60df9"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.94.0/shikigami-darwin-x64.tar.gz"
      sha256 "6060f0dd64a232ef0bb9dff2b9cdf44d0ff598c0566a04aba17114dfffe39300"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.94.0/shikigami-linux-arm64.tar.gz"
      sha256 "11fe0e675d680221b0693a63e6567ba6c508d2cea1cd2fd037e8e2c1b2404b0e"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.94.0/shikigami-linux-x64.tar.gz"
      sha256 "d5e64dda79fef10d459f78fa43efaa7442c27b427cb3ee51efce44bb2f6c92bc"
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
