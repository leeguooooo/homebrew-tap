class MailUse < Formula
  desc "Reads, searches and sends mail from Gmail, QQ, 163 and any IMAP account"
  homepage "https://github.com/leeguooooo/mail-use"
  version "4.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.2/mail-use-darwin-arm64.tar.gz"
      sha256 "7c37eec4c936c34a91441c787798501fa8a69322938cfdc351c5382eaa9eb196"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.2/mail-use-darwin-x64.tar.gz"
      sha256 "42fb5f60836c010e5ace25a0a7eede355048fbbae06ba4acd541b4fd8520058f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.2/mail-use-linux-arm64-gnu.tar.gz"
      sha256 "c4148000308cc6419761f1a5c125fb312d1257971d6657af512b9e77d119ea9d"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.1.2/mail-use-linux-x64-gnu.tar.gz"
      sha256 "91253b81d37721c142a80ef22b6baac075adb1533915cb1d0b55d68f10da27a5"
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
