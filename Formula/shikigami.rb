class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.91.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.91.0/shikigami-darwin-arm64.tar.gz"
      sha256 "c1af96fbabd2669eb7c312a92e80629fc3c4e4e8bc499c83dbf5a8966618e35e"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.91.0/shikigami-darwin-x64.tar.gz"
      sha256 "2b6d4d5586d1a37d8e82fce48236cfda52ec2af560a7f94c3b353d93a19fd16a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.91.0/shikigami-linux-arm64.tar.gz"
      sha256 "5e7846a7d8fc174ada34c3c99d7ad68380e8fd169ad675a58fc68c2326fa02a7"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.91.0/shikigami-linux-x64.tar.gz"
      sha256 "b5140cdc5efc71a1b86a19e2c1b04a91dec93563733d9a147f245750856fdd90"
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
