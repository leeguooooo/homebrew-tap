class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.85.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.0/shikigami-darwin-arm64.tar.gz"
      sha256 "2498fd10acfbe1eabff49b928c4498ea43e8ccf67302b3f9969f3c08a874bb11"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.0/shikigami-darwin-x64.tar.gz"
      sha256 "b8ff7789cdbe7556427e80928f72b64cc5014767228b60026eacc913883db582"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.0/shikigami-linux-arm64.tar.gz"
      sha256 "8420eff34d7da8f8a1444346c17fc2d0830bf191639b0692001e85c4a92cb2dc"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.85.0/shikigami-linux-x64.tar.gz"
      sha256 "bf78fb3cfc674afd11a091ce10b1c74edbf9f4a1b8df786914529a4d098cd282"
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
