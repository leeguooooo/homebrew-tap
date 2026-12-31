# repo: session-flow
class Sflow < Formula
  desc "Runs multi-step work across several AI coding sessions"
  homepage "https://github.com/leeguooooo/session-flow"
  version "@VERSION@"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/session-flow/releases/download/v@VERSION@/sflow-darwin-arm64.tar.gz"
      sha256 "@SHA256:sflow-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/session-flow/releases/download/v@VERSION@/sflow-darwin-x64.tar.gz"
      sha256 "@SHA256:sflow-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/session-flow/releases/download/v@VERSION@/sflow-linux-arm64.tar.gz"
      sha256 "@SHA256:sflow-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/session-flow/releases/download/v@VERSION@/sflow-linux-x64.tar.gz"
      sha256 "@SHA256:sflow-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "sflow"
    (bin/"sflow").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade sflow" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/sflow" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sflow --version")
  end
end
