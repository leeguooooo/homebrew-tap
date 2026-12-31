class Keytomo < Formula
  desc "Self-hosted personal password manager on your own Cloudflare account"
  homepage "https://keytomo.leeguoo.com"
  version "@VERSION@"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/keytomo/releases/download/v@VERSION@/keytomo-darwin-arm64.tar.gz"
      sha256 "@SHA256:keytomo-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/keytomo/releases/download/v@VERSION@/keytomo-darwin-x64.tar.gz"
      sha256 "@SHA256:keytomo-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/keytomo/releases/download/v@VERSION@/keytomo-linux-arm64.tar.gz"
      sha256 "@SHA256:keytomo-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/keytomo/releases/download/v@VERSION@/keytomo-linux-x64.tar.gz"
      sha256 "@SHA256:keytomo-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install Dir["*"]
    # Not a symlink: the launcher finds its files from its own path. bwu stays with bitwarden-use.
    bin.write_exec_script libexec/"bin/keytomo"
  end

  def caveats
    <<~EOS
      Developer preview: use test data only.
      Free for personal and noncommercial use: #{opt_libexec}/LICENSE

      Start with:
        keytomo setup

      A server you create keeps its keys here. Back them up; Homebrew never removes them:
        ~/.local/share/keytomo/.local/cloud
    EOS
  end

  test do
    assert_match version.to_s, (libexec/"RELEASE").read
    assert_match "keytomo", shell_output("#{bin}/keytomo --lang en help")
  end
end
