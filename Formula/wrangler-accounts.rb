class WranglerAccounts < Formula
  desc "Runs Wrangler against several Cloudflare accounts, one profile each"
  homepage "https://github.com/leeguooooo/wrangler-accounts"
  version "1.9.2"
  url "https://github.com/leeguooooo/wrangler-accounts/archive/refs/tags/v1.9.2.tar.gz"
  sha256 "5ab0fcbae2cfbc2d75e11bfe58902df4cb3a6185d66e94c5762d87b142d75ef6"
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
