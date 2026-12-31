class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.92.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.92.0/shikigami-darwin-arm64.tar.gz"
      sha256 "ba490e695c4b3d691ef813a9ad8b77291a587d6deb33b3f2019c562a9c5e5c23"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.92.0/shikigami-darwin-x64.tar.gz"
      sha256 "325b95cc759f08eb4db97dce34b006b92acb6f13a8d7be78e2b47268fd500349"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.92.0/shikigami-linux-arm64.tar.gz"
      sha256 "d0135980796f4c51fc6dd06239af10ff4f32e3969ccac725a10398c3a7bef5e4"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.92.0/shikigami-linux-x64.tar.gz"
      sha256 "13e40de0b4b7cf3c9cf92c2d5b550f39c5bfb6e3e4617e9a8fb953c4ba9ab4f3"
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
