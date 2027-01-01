class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.104.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.1/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "ef3eab697311b5b0c39e9f99fce8db2e89213671c96ce0d617a29764166d1ab0"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.1/shikigami-darwin-x64-signed.tar.gz"
      sha256 "b71da1373d47f799b0b133781c67c646884ec3525993cc954876fb44a6461f22"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.1/shikigami-linux-arm64.tar.gz"
      sha256 "7fcf461e0e14034df4873b40f03023aa0155b82035a564e124948cbaf158a9d8"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.104.1/shikigami-linux-x64.tar.gz"
      sha256 "8910b012f8317588b5e298448c3e75b0af21a0534f784be4cee6dc90502f0c94"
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
