class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.101.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.101.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "62de77f68109574ba1386b9ac594f1d281ee3fcb4650ce45de62e9c39ca4e582"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.101.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "64cae6bfbfc6a55e2c7269cd47e1dbd1e1efa027db0ebd3ce5fd63036706f150"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.101.0/shikigami-linux-arm64.tar.gz"
      sha256 "fc66766bb787c589c6b28ed584e23e9c9d2c81eb6d25b4108635432664c742f1"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.101.0/shikigami-linux-x64.tar.gz"
      sha256 "bcf68b5ddf4ac188ec8483e505db3247692f5241d9c24d3eb6b7b6524b5f5865"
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
