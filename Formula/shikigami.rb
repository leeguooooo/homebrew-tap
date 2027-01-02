class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.108.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.108.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "9cc9e4eed522334f627f0a5a170cc02a5e97cc78ec5b76325442b46d63cddf65"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.108.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "97afec52efd935fdee7302082e36392af36816bd08252f1a3021784f9a0cb8c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.108.0/shikigami-linux-arm64.tar.gz"
      sha256 "e40663c01140ba87176dfa344a2755727770bb7f55565acba4e61e17e8b37efc"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.108.0/shikigami-linux-x64.tar.gz"
      sha256 "0e727cd82fd0ff14adc02a4a9ae7779aa8bfbaa967ad83df77739c7d4f80bb96"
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
