class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.89.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.1/shikigami-darwin-arm64.tar.gz"
      sha256 "a6eaff6f3c0b8d3c72785ce59a0912798184beacdcc5e7a5c52400614624ab28"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.1/shikigami-darwin-x64.tar.gz"
      sha256 "d7dee64668562cfa27f0df28fdfee9937b85c5a99d4a1e482f60a71c5c1c5705"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.1/shikigami-linux-arm64.tar.gz"
      sha256 "93eeff5e7960e9b6debf03b87fb095fc2b3792514331653e0668da57c6f35d29"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.1/shikigami-linux-x64.tar.gz"
      sha256 "0d77d9c0c7da784e3bb82039ba7963e08b427cb031d25afc3f7751cae3f3053a"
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
