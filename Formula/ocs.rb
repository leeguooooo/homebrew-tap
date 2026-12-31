class Ocs < Formula
  desc "Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other"
  homepage "https://github.com/leeguooooo/open-cross-session"
  version "0.9.59"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.59/ocs-darwin-arm64.tar.gz"
      sha256 "282cf29ad3b4a181f2ae406e42b875580c06b09498cc5671c6215ab4c8dcc76a"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.59/ocs-darwin-x64.tar.gz"
      sha256 "01aa16f65cb600c7e1dea8f4432b3dccb2061dbe6191fbd9157b2e7e796d8aef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.59/ocs-linux-arm64.tar.gz"
      sha256 "79c38e39f0069de44c14ea8862423fc2df2ca98105beadc3b3e9fc7779f5c5f3"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.59/ocs-linux-x64.tar.gz"
      sha256 "3153989f39f650a67bfc38efff48a96dc3a1ad5ee715309d92701a0c7336989d"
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
