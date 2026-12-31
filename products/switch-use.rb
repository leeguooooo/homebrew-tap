# repo: switch-use
class SwitchUse < Formula
  desc "Controls a Nintendo Switch from the command-line"
  homepage "https://github.com/leeguooooo/switch-use"
  version "@VERSION@"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/switch-use/releases/download/v@VERSION@/switch-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:switch-use-darwin-arm64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/switch-use/releases/download/v@VERSION@/switch-use-linux-arm64.tar.gz"
      sha256 "@SHA256:switch-use-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/switch-use/releases/download/v@VERSION@/switch-use-linux-x64.tar.gz"
      sha256 "@SHA256:switch-use-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "switch-use"
    (bin/"switch-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade switch-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/switch-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/switch-use --version")
  end
end
