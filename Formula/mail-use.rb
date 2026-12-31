class MailUse < Formula
  desc "Reads, searches and sends mail from Gmail, QQ, 163 and any IMAP account"
  homepage "https://github.com/leeguooooo/mail-use"
  version "4.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.1/mail-use-darwin-arm64.tar.gz"
      sha256 "2b19ed589378c679d1e0079fddb2deff1d7e827a7a8fa2dc39f4362cad60da1d"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.1/mail-use-darwin-x64.tar.gz"
      sha256 "421b67080d5b91ebd20f59600859c7b85f9ded45870c63ffada3f4f77b9bf83a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.1/mail-use-linux-arm64-gnu.tar.gz"
      sha256 "dc963f6cadbd9138bd892a4d5e7a9bbd01ed9ad736297dd08b133ed4c2ec85a7"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.1/mail-use-linux-x64-gnu.tar.gz"
      sha256 "650c6b0da867965de873223a8f9d4038cb482a99ecbbe79f2b632dfb82c024a5"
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
