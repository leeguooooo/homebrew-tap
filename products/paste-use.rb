# repo: paste-use
class PasteUse < Formula
  desc "Searches and reuses Pastyx clipboard history from the command-line"
  homepage "https://github.com/leeguooooo/paste-use"
  version "@VERSION@"
  license "MIT"

  url "https://github.com/leeguooooo/paste-use/releases/download/v@VERSION@/paste-use-darwin-arm64.tar.gz"
  sha256 "@SHA256:paste-use-darwin-arm64.tar.gz@"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install "paste-use"
    (bin/"paste-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade paste-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/paste-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/paste-use --version")
  end
end
