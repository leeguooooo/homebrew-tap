# repo: claude-code-usage-bar
class ClaudeStatusbar < Formula
  desc "Status line for Claude Code with usage limits and context window"
  homepage "https://github.com/leeguooooo/claude-code-usage-bar"
  version "@VERSION@"
  license "MIT"

  url "https://github.com/leeguooooo/claude-code-usage-bar/releases/download/v@VERSION@/cs-darwin-arm64.tar.gz", using: :nounzip
  sha256 "@SHA256:cs-darwin-arm64.tar.gz@"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # Homebrew rewrites the libraries inside, which breaks their signature. It is unpacked after that.
    libexec.install "cs-darwin-arm64.tar.gz"
    (bin/"cs").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade claude-statusbar" >&2; exit 1 ;;
        esac
      fi
      export CLAUDE_STATUSBAR_NO_UPDATE=1
      exec "#{opt_libexec}/cs/cs" "$@"
    SH
  end

  post_install_steps do
    run "/usr/bin/tar", args: ["-xzf", "{{prefix}}/libexec/cs-darwin-arm64.tar.gz", "-C", "{{prefix}}/libexec"], writable_paths: "{{prefix}}/libexec"
  end

  def caveats
    <<~EOS
      Add it to Claude Code:
        cs --setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cs --version")
  end
end
