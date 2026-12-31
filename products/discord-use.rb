# repo: discord-use
class DiscordUse < Formula
  desc "Reads and sends your Discord messages from the command-line"
  homepage "https://github.com/leeguooooo/discord-use"
  version "@VERSION@"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/discord-use/releases/download/v@VERSION@/discord-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:discord-use-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/discord-use/releases/download/v@VERSION@/discord-use-darwin-x64.tar.gz"
      sha256 "@SHA256:discord-use-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/discord-use/releases/download/v@VERSION@/discord-use-linux-arm64.tar.gz"
      sha256 "@SHA256:discord-use-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/discord-use/releases/download/v@VERSION@/discord-use-linux-x64.tar.gz"
      sha256 "@SHA256:discord-use-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "discord-use"
    (bin/"discord-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade discord-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/discord-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/discord-use --version")
  end
end
