class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.103.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.103.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "6d5a55793d1305e086a8fe83eef755f41a9604e6b25173a324ecb27d49d86f51"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.103.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "3002702d2dbdf54f803f90b47214eb9012ebce0aded1488567eaea99db47c91b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.103.0/shikigami-linux-arm64.tar.gz"
      sha256 "ad0ad3774a02a5d7ed3213449cffac8f2947295049270c0bb292fe65ad4a4ac5"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.103.0/shikigami-linux-x64.tar.gz"
      sha256 "606dee3e58615b1b01bb3d02c8f21f0cf41ebe75dedcda9d49f763fa5222d3cf"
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
