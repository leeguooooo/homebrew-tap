class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.89.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.0/shikigami-darwin-arm64.tar.gz"
      sha256 "452227b52dfe0ef459269d6d086771e0b003cde2d706413bc3bebd53d6a72b11"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.0/shikigami-darwin-x64.tar.gz"
      sha256 "b4aac0b322174079721dc96faad61c1e356ec43f16e7a72bbf5f60f9b20d981a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.0/shikigami-linux-arm64.tar.gz"
      sha256 "ff91e5aaaf852a1bae93085ffd71f5b8e8a5cd15baa46cf835bf68d9b33a6c06"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.89.0/shikigami-linux-x64.tar.gz"
      sha256 "ce6a9c3401d2ad135c3fd232ba97238de0a81e202dc02087db711e96cb8355f9"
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
