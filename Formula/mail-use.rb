class MailUse < Formula
  desc "Reads, searches and sends mail from Gmail, QQ, 163 and any IMAP account"
  homepage "https://github.com/leeguooooo/mail-use"
  version "4.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.4.0/mail-use-darwin-arm64.tar.gz"
      sha256 "284d282393b6c268e5c787a0fde2035e215a1e97113f3775c91eb69e9c9b8b8a"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.4.0/mail-use-darwin-x64.tar.gz"
      sha256 "854312e7ac7635473b075ab98ca95637853634d3813aefe179bb7254519ab517"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.4.0/mail-use-linux-arm64-gnu.tar.gz"
      sha256 "23787a085cf73210b74f0f8c725818866a30048d75572a5c73743898462ac49b"
    end
    on_intel do
      url "https://github.com/leeguooooo/mail-use/releases/download/v4.4.0/mail-use-linux-x64-gnu.tar.gz"
      sha256 "29fc2da9661e8b17af1a2df9699f8f0b4ddde5eec7ad7469689afd3a593a5fac"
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
