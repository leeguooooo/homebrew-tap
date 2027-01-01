class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.102.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.102.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "50265e3758680462b9c56ed062ad41c753b2b45a31df654b519258102202d5df"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.102.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "313813565d93eb11d954706eba334cd6f3f3662a4ccb375b2dde67cc1323b380"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.102.0/shikigami-linux-arm64.tar.gz"
      sha256 "516a1477a3d44603f4fbd7769f16ec6a07db3b51054cbafac02e3d0286e6f018"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.102.0/shikigami-linux-x64.tar.gz"
      sha256 "6a7d60762625bee7891a414bbfd53e1747ae0c09ecbc34054b5cfa83f9042e5a"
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
