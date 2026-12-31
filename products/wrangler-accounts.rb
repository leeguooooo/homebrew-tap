# repo: wrangler-accounts
class WranglerAccounts < Formula
  desc "Runs Wrangler against several Cloudflare accounts, one profile each"
  homepage "https://github.com/leeguooooo/wrangler-accounts"
  version "@VERSION@"
  url "https://github.com/leeguooooo/wrangler-accounts/archive/refs/tags/v@VERSION@.tar.gz"
  sha256 "@SOURCE@"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "lib", "completions", "plugins", "skills", "package.json"
    (bin/"wrangler-accounts").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{opt_libexec}/bin/wrangler-accounts.js" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wrangler-accounts --version")
  end
end
