class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.87.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.0/shikigami-darwin-arm64.tar.gz"
      sha256 "7dc6ded143edc66e0b3ce7ff806b4e214cfeed33cc9e68256c76af1290c87d9d"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.0/shikigami-darwin-x64.tar.gz"
      sha256 "a70975e6883f2901c16daccdb36a1208969e64ee4f4462feba5032d684c5418f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.0/shikigami-linux-arm64.tar.gz"
      sha256 "43f1b5289f334dc3806b1f2353f31289fbb56db84a45a1aa8faa97adb260aa41"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.0/shikigami-linux-x64.tar.gz"
      sha256 "1fe9a1c868f7428f3cbfd2a45539bc8ef5c05198f51c8765d246208d020a9c41"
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
