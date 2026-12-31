class MailUse < Formula
  desc "Reads, searches and sends mail from Gmail, QQ, 163 and any IMAP account"
  homepage "https://github.com/leeguooooo/mail-use"
  version "4.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.3.0/mail-use-darwin-arm64.tar.gz"
      sha256 "9dc16e5ec373e39dbe145bb549fe673a64048648aadde956e956d7a67724331e"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.3.0/mail-use-darwin-x64.tar.gz"
      sha256 "850643663b65e66aecae775d0ef758ef4f005cd6d8e6da0a24c8987f90af7181"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.3.0/mail-use-linux-arm64-gnu.tar.gz"
      sha256 "003679bf7e37784a69706adfda995112f8d750f6971fee64dfc6dc1d1a11c16a"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.3.0/mail-use-linux-x64-gnu.tar.gz"
      sha256 "151df6ea40c9dce9c7ab5cbe3b5aa7bd6d25efb60843a568343743ae8c79818d"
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
