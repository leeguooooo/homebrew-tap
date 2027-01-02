class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.109.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.1/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "f0efebfe9a489ace3cc48f0eab2e7cfcfc6d84332cac3427a30b4367951e3657"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.1/shikigami-darwin-x64-signed.tar.gz"
      sha256 "162946bd497aa270a264a260e8aa8b7cc03e2569c0c2209fa567871675a1d372"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.1/shikigami-linux-arm64.tar.gz"
      sha256 "090269d8d852809a07f81d868996969314b14a44c2a65c9e72bf40ec83624603"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.1/shikigami-linux-x64.tar.gz"
      sha256 "822aa45528e71db94290f2cd7b3be03999aea389ccb614e19dbba18d115a8ea2"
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
