class Ocs < Formula
  desc "Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other"
  homepage "https://github.com/leeguooooo/open-cross-session"
  version "0.9.63"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.63/ocs-darwin-arm64.tar.gz"
      sha256 "fbd0c3d30175291b9ebb9d7c9b5aee4f5b520733919547fcaa2e0017903f6ee9"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.63/ocs-darwin-x64.tar.gz"
      sha256 "628c24a759e5ff045f8f1f85bc78c07ecc24232ff6852dc62ee70b2acb7b4eec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.63/ocs-linux-arm64.tar.gz"
      sha256 "b08f72ac8b9f2c0a5a3b75734dd22fb1162e535645b54a793934f30afc2a4448"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.63/ocs-linux-x64.tar.gz"
      sha256 "c116982762373f118cc382c9a9815251af06bda5812cd7e8c00bf39d4d3ab261"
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
