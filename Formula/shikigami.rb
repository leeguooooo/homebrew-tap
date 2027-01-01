class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.106.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.106.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "d9b5552dcd0ff6a78a411df2eb339313400dce03575b9130b9c71e6ff7f8a74a"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.106.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "1a14bdcebe1c2787f3636137368c3227569e5f2df77c2cc831b617822c690d50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.106.0/shikigami-linux-arm64.tar.gz"
      sha256 "ba7502f22153fe2c0fe7e6a5914920088424b930aa649133e3da6e85617921b2"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.106.0/shikigami-linux-x64.tar.gz"
      sha256 "61cac78e11822ef4b5a9ae1e0ccfdde68650bd6e4af75b00fbb828474c7dc612"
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
