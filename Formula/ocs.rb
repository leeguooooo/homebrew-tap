class Ocs < Formula
  desc "Lets Claude Code, Codex, Pi and Hermes sessions message and wake each other"
  homepage "https://github.com/leeguooooo/open-cross-session"
  version "0.9.60"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.60/ocs-darwin-arm64.tar.gz"
      sha256 "0cb4291c9a4cdef6fa581a5feeba25f68dd3ccc438a5fec8ad8b7c7938739d21"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.60/ocs-darwin-x64.tar.gz"
      sha256 "eabadb1c23588e6c3e86038cba17b4011059d63ac9b106bf4acf58a1d1d45f16"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.60/ocs-linux-arm64.tar.gz"
      sha256 "7330244fddda0f9fd1e854ba3ef8ad5033cab0c2a722a17ae098272dfd52d7b1"
    end
    on_intel do
      url "https://github.com/leeguooooo/open-cross-session/releases/download/v0.9.60/ocs-linux-x64.tar.gz"
      sha256 "502d59f17ae5d7137108d9af7597a732c2d256975ff9d87d912d8916a44ec756"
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
