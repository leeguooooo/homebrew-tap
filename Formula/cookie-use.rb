class CookieUse < Formula
  desc "Captures, stores and applies logged-in website sessions across browsers"
  homepage "https://github.com/leeguooooo/cookie-use"
  version "0.11.10"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/cookie-use/releases/download/v0.11.10/cookie-use-darwin-arm64.tar.gz"
      sha256 "ce35159482ae1b32cd7ecc15780b3a303e1538698787891e99a41ba970823c41"
    end
    on_intel do
      url "https://github.com/leeguooooo/cookie-use/releases/download/v0.11.10/cookie-use-darwin-x64.tar.gz"
      sha256 "6e231fe5b99f0b4ff3101b56fc0134cab073ec21e6ae8515ee38ed47038b0bcc"
    end
  end

  def install
    bin.install "cookie-use"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cookie-use --version")
  end
end
