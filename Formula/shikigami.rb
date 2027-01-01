class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.107.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.107.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "df5ecc9c6904c6e7f279e19def69907a67307a42c72e11016f37d0504292b055"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.107.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "72075d5047fa212f1d434e3e7db683632e7e72d5a8b2b0fbf1d686faf8d54488"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.107.0/shikigami-linux-arm64.tar.gz"
      sha256 "ee636fbc0b9e28aad0ada8c5620f2ce374f272492c1f39bb46978729bb5c5357"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.107.0/shikigami-linux-x64.tar.gz"
      sha256 "0e6827754e4c0aad344e119bc797fd32b52c38879d6f205da66952aae6d1e4d8"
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
