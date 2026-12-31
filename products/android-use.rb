# repo: android-use
class AndroidUse < Formula
  desc "Lets AI agents drive a real Android phone"
  homepage "https://github.com/leeguooooo/android-use"
  version "@VERSION@"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/android-use/releases/download/v@VERSION@/android-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:android-use-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/android-use/releases/download/v@VERSION@/android-use-darwin-x64.tar.gz"
      sha256 "@SHA256:android-use-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/leeguooooo/android-use/releases/download/v@VERSION@/android-use-linux-x64.tar.gz"
      sha256 "@SHA256:android-use-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "android-use"
    (bin/"android-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade android-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/android-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/android-use --version")
  end
end
