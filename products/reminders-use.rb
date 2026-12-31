# repo: reminders-use
class RemindersUse < Formula
  desc "Reads and writes Apple Reminders from the command-line"
  homepage "https://github.com/leeguooooo/reminders-use"
  version "@VERSION@"
  license "MIT"

  url "https://github.com/leeguooooo/reminders-use/releases/download/v@VERSION@/reminders-use-darwin-universal.tar.gz"
  sha256 "@SHA256:reminders-use-darwin-universal.tar.gz@"

  depends_on macos: :sonoma

  def install
    # Reminders access belongs to the signed app, so the command runs inside it.
    # Homebrew unpacks into the single top folder, which is the app itself.
    (libexec/"reminders-use.app").install "Contents"
    (bin/"reminders-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade reminders-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/reminders-use.app/Contents/MacOS/reminders-use" "$@"
    SH
  end

  def caveats
    <<~EOS
      Allow it once:
        reminders-use authorize

      Teach Claude Code and Codex to use it:
        reminders-use skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reminders-use version")
  end
end
