class PasteUse < Formula
  desc "Searches and reuses Pastyx clipboard history from the command-line"
  homepage "https://github.com/leeguooooo/paste-use"
  version "0.1.5"
  license "MIT"

  url "https://github.com/leeguooooo/paste-use/releases/download/v0.1.5/paste-use-darwin-arm64.tar.gz"
  sha256 "3be0a9af604c91ec88d85570aab40c905fd3a07a1a0b89509b7140a31c63b3e6"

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
