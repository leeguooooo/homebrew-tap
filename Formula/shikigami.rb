class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.83.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.83.0/shikigami-darwin-arm64.tar.gz"
      sha256 "e86d65f40bc9a6ce0e47c176af2440040d574905bb2aeefc97e923c3301be329"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.83.0/shikigami-darwin-x64.tar.gz"
      sha256 "1cedbb01eabe0f42c8842cee4a2b88d7ff7e51b3e51f83d9c993ddda9b603707"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.83.0/shikigami-linux-arm64.tar.gz"
      sha256 "46fb6f26dab281492dde8b557825a3d2741f2764b270bfe5cb83df839c3bc218"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.83.0/shikigami-linux-x64.tar.gz"
      sha256 "c4350be8052d472be808a31b9df70f153b937384cb9aa9d6d55cffb0f04a01ba"
    end
  end

  def install
    bin.install "shikigami"
    bin.install_symlink "shikigami" => "shiki"
  end

  def caveats
    <<~EOS
      Teach Claude Code, Codex and Pi to use it:
        shikigami skill install
      It keeps itself up to date through Homebrew. To turn that off:
        shikigami upgrade --auto off
      Before you uninstall it, stop on-call:
        shikigami lark oncall uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shikigami --version")
  end
end
