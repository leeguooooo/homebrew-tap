class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.104.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "b97cba66fa5b20e97dbca6072bc5ce4e07b11ac5b32223eaecea43b98968bfe2"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "5d65366fbb25e34c2135eb9c45269e7f341f4f5d515d1a062887e40cf96b4bd2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.0/shikigami-linux-arm64.tar.gz"
      sha256 "03a9e86fa8a2e830f703c7c7eba3b40e9a92b7da600f4c77d3ee3e4b4958cfd3"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.0/shikigami-linux-x64.tar.gz"
      sha256 "92003c69c260387ea577ee647bba86da5b07257252eba5eed738111902174af3"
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
