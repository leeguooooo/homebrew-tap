class Htmldock < Formula
  desc "Uploads HTML made by coding agents to a private reader for your team"
  homepage "https://github.com/leeguooooo/htmldock"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/htmldock/releases/download/v0.6.0/htmldock-darwin-arm64"
      sha256 "0799ff77548d808cf176c0c8cbe493b7942b02346920eab08f6fad2e40c05c4c"
    end
    on_intel do
      url "https://github.com/leeguooooo/htmldock/releases/download/v0.6.0/htmldock-darwin-x64"
      sha256 "ae0e60d321f9a9602a36c027993169f913fb7dcd92a3eb3e1c689a2f701946d4"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/leeguooooo/htmldock/releases/download/v0.6.0/htmldock-linux-x64"
      sha256 "ea6e94ea6c5ce51c4cb321f331d3ced89935d146640895d62f9a16e2e7082914"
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
