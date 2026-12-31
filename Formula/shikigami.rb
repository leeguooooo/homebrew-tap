class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.100.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.100.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "0c3ace1e8bd5fbd0ce0de9c9c0947f82cd9fd7a5b3122965b7f31a7317f01d64"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.100.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "9f6ec4bb394720d58c970456066d341714e40da4ec5f7379e909b09b74097b06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.100.0/shikigami-linux-arm64.tar.gz"
      sha256 "f1081c2d8055fd3368f0c83908ac7a488bceb84fa8a500790e8a2727e2facfec"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.100.0/shikigami-linux-x64.tar.gz"
      sha256 "30a8952cf863c9bee679c84019d2ae6fba0a9516899873230efb376a7f81a6cc"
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
