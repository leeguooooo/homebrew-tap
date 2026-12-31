class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.96.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.96.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "9d3298ad2feaa089d2523ccff9dd4d4f98a0511cf5c11bdd13c8e261d8a80711"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.96.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "417cb77a73e6f289a6faab09e876b5f387d2b8f7bc422cd6365ef11319558312"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.96.0/shikigami-linux-arm64.tar.gz"
      sha256 "08e85f73f9840832eada58347d5c184eea3d7d9b762a88f21aa35099b4b0d142"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.96.0/shikigami-linux-x64.tar.gz"
      sha256 "08090ed38ba8e7534208c65213d634a1c6a6fbc37fe9af564e67fb8cd6c4f746"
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
