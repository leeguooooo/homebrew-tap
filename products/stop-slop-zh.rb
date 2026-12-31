# repo: stop-slop-zh
class StopSlopZh < Formula
  desc "Finds the marks of machine writing in Chinese text"
  homepage "https://github.com/leeguooooo/stop-slop-zh"
  version "@VERSION@"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v@VERSION@/stop-slop-aarch64-apple-darwin.tar.gz"
      sha256 "@SHA256:stop-slop-aarch64-apple-darwin.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v@VERSION@/stop-slop-x86_64-apple-darwin.tar.gz"
      sha256 "@SHA256:stop-slop-x86_64-apple-darwin.tar.gz@"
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
