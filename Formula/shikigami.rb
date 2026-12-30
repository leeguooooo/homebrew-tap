class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/leeguooooo/shikigami"
  version "0.87.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.1/shikigami-darwin-arm64.tar.gz"
      sha256 "c59a9cd20b14725e51b0862fa0ac5dbca8e006a2e8bb444dc3c8cee950709a23"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.1/shikigami-darwin-x64.tar.gz"
      sha256 "a5e3a1883e7d2b89f77c2044ec4ce7fb84948271d47dd265401c09826b4d83d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.1/shikigami-linux-arm64.tar.gz"
      sha256 "d83014b8ebb0993faf2a8d56fb185e8440ee1e77437df99e5ade1610fab4c929"
    end
    on_intel do
      url "https://github.com/leeguooooo/shikigami/releases/download/v0.87.1/shikigami-linux-x64.tar.gz"
      sha256 "ba69a3ef061947d159759c1c6ff19e6d8ad28539e3bf0449370e11756f0e30bc"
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
