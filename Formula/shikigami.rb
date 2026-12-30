class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.86.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.1/shikigami-darwin-arm64.tar.gz"
      sha256 "5bdd8d402ac91f652c0a6eafcca0234599439b3b058181c78e60c9b6c57f5a32"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.1/shikigami-darwin-x64.tar.gz"
      sha256 "ef585bb7bbc7d4ae84df491c84beee375b4000ead00b46e6a4e52976c08217b4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.1/shikigami-linux-arm64.tar.gz"
      sha256 "f931df8cce854dc18c0d866e0e950fc5a2f4f822c521c976ff1e0e68c7653eea"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.1/shikigami-linux-x64.tar.gz"
      sha256 "d1428a33aa527ad2d45679b9e61060f3216e5ced7f04a5f127a6970d9bf97add"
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
