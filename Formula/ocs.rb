class Ocs < Formula
  desc "Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other"
  homepage "https://github.com/leeguooooo/open-cross-session"
  version "0.9.64"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.64/ocs-darwin-arm64.tar.gz"
      sha256 "60056b409887d8137671e85272059dec82f9b61d52333045f9850ebf1ca47a3f"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.64/ocs-darwin-x64.tar.gz"
      sha256 "b57c60dd56b134c50f5859841b0c14819249c8ef1b97ef0adfd2e13dcfdd01aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.64/ocs-linux-arm64.tar.gz"
      sha256 "b4a3ea865fcfe5ecbf3bd56aca281721a6ba70a2bee6481058ad2afdb4d66574"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.64/ocs-linux-x64.tar.gz"
      sha256 "11a76ff3f2d4d3757d1b0e51b1e62bb436dbfee0a8a8914892df5046a0e7d626"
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
