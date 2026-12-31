# repo: htmldock
class Htmldock < Formula
  desc "Uploads HTML made by coding agents to a private reader for your team"
  homepage "https://github.com/leeguooooo/htmldock"
  version "@VERSION@"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/htmldock/releases/download/v@VERSION@/htmldock-darwin-arm64"
      sha256 "@SHA256:htmldock-darwin-arm64@"
    end
    on_intel do
      url "https://github.com/leeguooooo/htmldock/releases/download/v@VERSION@/htmldock-darwin-x64"
      sha256 "@SHA256:htmldock-darwin-x64@"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/leeguooooo/htmldock/releases/download/v@VERSION@/htmldock-linux-x64"
      sha256 "@SHA256:htmldock-linux-x64@"
    end
  end

  def install
    libexec.install Dir["htmldock-*"].first => "htmldock"
    chmod 0755, libexec/"htmldock"
    (bin/"htmldock").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade htmldock" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/htmldock" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/htmldock --version")
  end
end
