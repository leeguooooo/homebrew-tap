class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.85.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.2/shikigami-darwin-arm64.tar.gz"
      sha256 "faa021bbf0190a237db1d8b07c6b06b333c70588d76ed431ea4a79aeb8de9d05"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.2/shikigami-darwin-x64.tar.gz"
      sha256 "d3214b8d0a0c1589c8e337e0fa6ea3df6c5337ac51f36a239c8c74d7d18607c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.2/shikigami-linux-arm64.tar.gz"
      sha256 "8be63ae2492a91d358432bfa816364e353c794026578081f12bbff7edae5bcbb"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.2/shikigami-linux-x64.tar.gz"
      sha256 "93d6082dedffba0eec8ee9dfdf2a402daa919cd584066770182aa61e09fe83cb"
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
