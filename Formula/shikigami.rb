class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.93.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.93.0/shikigami-darwin-arm64.tar.gz"
      sha256 "7a775d2d219700d987a0598274e06f062026a90307e27afb3e24f8929db6d047"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.93.0/shikigami-darwin-x64.tar.gz"
      sha256 "5ce978d067434f0c6df0a2ef76909871c00060842fee9f243018fe09e888b068"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.93.0/shikigami-linux-arm64.tar.gz"
      sha256 "d5bba3e44b668ea46f19f5b25e6e8c0524991d6dbfcd041af51fdd059b9f4a53"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.93.0/shikigami-linux-x64.tar.gz"
      sha256 "f051fd5bef9b9ffd4b40722b218663b9f86869b549588209d51691e734a2a5de"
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
