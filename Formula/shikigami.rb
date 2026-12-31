class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.98.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.98.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "d23326f4775116b26678c74fead80b75ba7d4fbde2e72e2892ba2cc869905610"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.98.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "ac76a7ce98bac642ad24fb98d876d0f758b2b245e3e1798f5867f9e5992e1adf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.98.0/shikigami-linux-arm64.tar.gz"
      sha256 "0b29b6c8738e9c4f4f76e80e5d80404bd0eba37f06287bb9c3f0634a7516c10e"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.98.0/shikigami-linux-x64.tar.gz"
      sha256 "24008e49136bb9fe4c99ec3ac4163d97ca05e137926507c3664a8dd479f36169"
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
