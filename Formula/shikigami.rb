class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.88.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.88.0/shikigami-darwin-arm64.tar.gz"
      sha256 "907c6d999301dada3cfd18d9190563277e910438739220a5d26cbfa50d7203ab"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.88.0/shikigami-darwin-x64.tar.gz"
      sha256 "a5d7848243e2f2276458b7fbe07709b936b5f273d52b7568f14670161eaaea71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.88.0/shikigami-linux-arm64.tar.gz"
      sha256 "c46d6af2e2a29cd4b7c543d374335d9a8dcab361be049204748d0d763b0a2cc3"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.88.0/shikigami-linux-x64.tar.gz"
      sha256 "a68fcb1f9ef46b7cd693b7858dbf7d8defb3a3bb30d3f7e734d97f11be477f96"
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
