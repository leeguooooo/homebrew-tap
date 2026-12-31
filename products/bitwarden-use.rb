class BitwardenUse < Formula
  desc "Bitwarden and Vaultwarden command-line client with passkey support"
  homepage "https://github.com/leeguooooo/bitwarden-use"
  version "@VERSION@"
  license "MIT"

  url "https://github.com/leeguooooo/bitwarden-use/releases/download/v@VERSION@/bitwarden-use-aarch64-apple-darwin.tar.gz"
  sha256 "@SHA256:bitwarden-use-aarch64-apple-darwin.tar.gz@"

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
