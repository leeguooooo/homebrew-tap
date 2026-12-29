class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.84.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.0/shikigami-darwin-arm64.tar.gz"
      sha256 "178a5e9b7797f694e8302ac81428b0238f1a66043fcc09844ba32b91032f81ec"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.0/shikigami-darwin-x64.tar.gz"
      sha256 "b5181f9c1f5a72fe1be815ba2397d44c54db844c005a83a15158064bbbc53130"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.0/shikigami-linux-arm64.tar.gz"
      sha256 "4c5a628bf8f0bac8cf659f232dd473ea3d348fcf37faa53031ae812725568c5b"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.84.0/shikigami-linux-x64.tar.gz"
      sha256 "a0efe79ae484ea3e883f1b52f204c55bee646a0b463462397482a4bc3d9f97f5"
    end
  end

  def install
    bin.install "shikigami"
    bin.install_symlink "shikigami" => "shiki"
  end

  def caveats
    return if OS.mac? # the app goes through it

    <<~EOS
      Teach Claude Code, Codex and Pi to use it:
        shikigami skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shikigami --version")
  end
end
