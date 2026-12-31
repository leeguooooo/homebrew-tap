class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.99.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.99.0/shikigami-darwin-arm64-signed.tar.gz"
      sha256 "0f149fd63d99d134891453ab9992f5110d62e2c024432f7a0c50791e908b2117"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.99.0/shikigami-darwin-x64-signed.tar.gz"
      sha256 "4a7b3d12f1d20ad807faa6a8e9b926874d89269056a024551619f64af4dfcb75"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.99.0/shikigami-linux-arm64.tar.gz"
      sha256 "74bdfe674add9bcdb4295a2d8fc8e0bea0c570ef26bd47e22e50b257771ec0af"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.99.0/shikigami-linux-x64.tar.gz"
      sha256 "d1c219ec1a13eee7a2de50733229c894f57a0b584f80741b744f80db2aa5e5ba"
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
