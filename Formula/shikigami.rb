class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.105.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.105.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "97d9aa8b3885c7c320d6c04ab6dbb1f49d0ef6b708dcc42fb4bfab95fb401ada"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.105.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "70cc8c44593e8d2c8297579cecc39eb69b7b021cc5b6b7ede14d48b90bcc4d50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.105.0/shikigami-linux-arm64.tar.gz"
      sha256 "d3737d01afae85f5a3dabb83b08a4488dbd58edeaa2859329ef169741149cff3"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.105.0/shikigami-linux-x64.tar.gz"
      sha256 "71a436bef397a261dfc59c99a37f7400d6a689e0c17ad5057fc4ff5d2d38e3ef"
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
