class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.109.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "41e903e1ba51ce31fec373902f4b894185583991a3005a17e6fa8e6a2fb5e464"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "13bdbc1eb4af4f0f69e6f569167d6e6c2432b343ebfb821985cd1c88a5b4ca4c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.0/shikigami-linux-arm64.tar.gz"
      sha256 "cfa9ec3886e014a84fec7a5edb89bf4e047558f3f3bf05790efc7962093ed284"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.109.0/shikigami-linux-x64.tar.gz"
      sha256 "54cff00d97848d3bef914ba4a746ca453ed680efc10192cefc154d6c07dc0e8d"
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
