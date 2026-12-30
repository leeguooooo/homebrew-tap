class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.85.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.1/shikigami-darwin-arm64.tar.gz"
      sha256 "53c9ce5df0aed6542730ee96e0b5fa539ef615bffbb6b868cd2171e7e9348614"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.1/shikigami-darwin-x64.tar.gz"
      sha256 "3e1bf7d0d08b9088a587ddf98260987754188a25e2f494b2ee291a98247e1e58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.1/shikigami-linux-arm64.tar.gz"
      sha256 "ac1b0396b5343b7c892c63464694fb2e4ef5e0ce3a036ce2daa6ba63f3824663"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.1/shikigami-linux-x64.tar.gz"
      sha256 "95def2be4e45ce7c1aaa3ea0fd36cca5cbfa3ae1a8af5c079ecb2bdc08b26597"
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
