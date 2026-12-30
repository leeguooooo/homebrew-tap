class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.84.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.1/shikigami-darwin-arm64.tar.gz"
      sha256 "2c946f0c86302f14bea08fb0a117f6bc61c8ffd8fb3c4b9a0dddccfbc9034ae4"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.1/shikigami-darwin-x64.tar.gz"
      sha256 "c529bacad9b629a2b5126c286b020975f07becc778e4ac8e2e66eac50c2b5798"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.1/shikigami-linux-arm64.tar.gz"
      sha256 "b89179cbf73a1337d25e8c7b5152a14881c87145a9d0a895a382cf20ea3be231"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.1/shikigami-linux-x64.tar.gz"
      sha256 "cec229d4263cb7778f0703a4abe750580c5a38a2f92c61a53942645a23234714"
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
