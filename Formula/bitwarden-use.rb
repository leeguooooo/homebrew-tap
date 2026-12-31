class BitwardenUse < Formula
  desc "Bitwarden and Vaultwarden command-line client with passkey support"
  homepage "https://github.com/leeguooooo/bitwarden-use"
  version "0.12.9"
  license "MIT"

  url "https://github.com/leeguooooo/bitwarden-use/releases/download/v0.12.9/bitwarden-use-aarch64-apple-darwin.tar.gz"
  sha256 "97ccc719b3c260112b20d88bdbf4b6c331974fc9f4a38e0da6df14aff1bf67af"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bitwarden-use", "bitwarden-use-agent"
    bin.install_symlink "bitwarden-use" => "bwu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bitwarden-use --version")
  end
end
