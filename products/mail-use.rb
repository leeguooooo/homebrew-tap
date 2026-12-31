class MailUse < Formula
  desc "Reads, searches and sends mail from Gmail, QQ, 163 and any IMAP account"
  homepage "https://github.com/leeguooooo/mail-use"
  version "@VERSION@"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v@VERSION@/mail-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:mail-use-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v@VERSION@/mail-use-darwin-x64.tar.gz"
      sha256 "@SHA256:mail-use-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v@VERSION@/mail-use-linux-arm64-gnu.tar.gz"
      sha256 "@SHA256:mail-use-linux-arm64-gnu.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v@VERSION@/mail-use-linux-x64-gnu.tar.gz"
      sha256 "@SHA256:mail-use-linux-x64-gnu.tar.gz@"
    end
  end

  def install
    bin.install "mail-use"
    bin.install_symlink "mail-use" => "mailbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mail-use --version")
  end
end
