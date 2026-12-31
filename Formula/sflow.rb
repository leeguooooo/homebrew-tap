class Sflow < Formula
  desc "Runs multi-step work across several AI coding sessions"
  homepage "https://github.com/leeguooooo/session-flow"
  version "0.13.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/session-flow/releases/download/v0.13.5/sflow-darwin-arm64.tar.gz"
      sha256 "41f8609dbc75db97f13258da7a1b36386ddddeb8758664282aa0fca37261de1e"
    end
    on_intel do
      url "https://github.com/leeguooooo/session-flow/releases/download/v0.13.5/sflow-darwin-x64.tar.gz"
      sha256 "41ae58f5c71e4df858b377366a3276f2adbd9cb782c58bf01c4925a57c117e9d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/session-flow/releases/download/v0.13.5/sflow-linux-arm64.tar.gz"
      sha256 "027f37cb9d21b7d127fa316b8b9dc374391ecdab8c8692354127c8877d9b98d5"
    end
    on_intel do
      url "https://github.com/leeguooooo/session-flow/releases/download/v0.13.5/sflow-linux-x64.tar.gz"
      sha256 "62fabcd7b3d28db7bd2ec57659683338b39436f278f8bfa284456a2909e9283d"
    end
  end

  def install
    libexec.install "sflow"
    (bin/"sflow").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade sflow" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/sflow" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sflow --version")
  end
end
