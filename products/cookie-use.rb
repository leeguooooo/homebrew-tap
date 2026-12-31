class CookieUse < Formula
  desc "Captures, stores and applies logged-in website sessions across browsers"
  homepage "https://github.com/leeguooooo/cookie-use"
  version "@VERSION@"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/cookie-use/releases/download/v@VERSION@/cookie-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:cookie-use-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/cookie-use/releases/download/v@VERSION@/cookie-use-darwin-x64.tar.gz"
      sha256 "@SHA256:cookie-use-darwin-x64.tar.gz@"
    end
  end

  def install
    bin.install "cookie-use"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cookie-use --version")
  end
end
