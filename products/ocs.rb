# repo: open-cross-session
class Ocs < Formula
  desc "Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other"
  homepage "https://github.com/leeguooooo/open-cross-session"
  version "@VERSION@"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v@VERSION@/ocs-darwin-arm64.tar.gz"
      sha256 "@SHA256:ocs-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v@VERSION@/ocs-darwin-x64.tar.gz"
      sha256 "@SHA256:ocs-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v@VERSION@/ocs-linux-arm64.tar.gz"
      sha256 "@SHA256:ocs-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v@VERSION@/ocs-linux-x64.tar.gz"
      sha256 "@SHA256:ocs-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "ocs"
    (bin/"ocs").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade ocs" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/ocs" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ocs --version")
  end
end
