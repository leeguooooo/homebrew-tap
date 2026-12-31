class StopSlopZh < Formula
  desc "Finds the marks of machine writing in Chinese text"
  homepage "https://github.com/leeguooooo/stop-slop-zh"
  version "1.29.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v1.29.2/stop-slop-aarch64-apple-darwin.tar.gz"
      sha256 "d98e654ccf831b8018cb4f348b3c4817093e4e5177c9e90f086655c850504cf4"
    end
    on_intel do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v1.29.2/stop-slop-x86_64-apple-darwin.tar.gz"
      sha256 "7394733bebe6a8da619a1b60f564ddea161f6933ebb4e1a52f98fc084c00f235"
    end
  end

  def install
    libexec.install "stop-slop"
    (bin/"stop-slop").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade stop-slop-zh" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/stop-slop" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stop-slop --version")
  end
end
