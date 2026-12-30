class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.86.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.0/shikigami-darwin-arm64.tar.gz"
      sha256 "e2ae013ad9d35ba6be7d8e488125eac0970e57f025f662c8dfa6e889262add82"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.0/shikigami-darwin-x64.tar.gz"
      sha256 "c8400f666f60cd45bdd5c6e2f940aa2d7d0513148de43054ce0d7e7b383bb2d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.0/shikigami-linux-arm64.tar.gz"
      sha256 "f03e73e3556a2f7aebf0e69a93be6c2223a6b83b6346c17af912e281db7700aa"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.86.0/shikigami-linux-x64.tar.gz"
      sha256 "07fdf512cc1e984590ab99064bd7103fe791b8feb912c6ea5506adf6b14f87ea"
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
