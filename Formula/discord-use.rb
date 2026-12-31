class DiscordUse < Formula
  desc "Reads and sends your Discord messages from the command-line"
  homepage "https://github.com/leeguooooo/discord-use"
  version "0.2.6"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/discord-use/releases/download/v0.2.6/discord-use-darwin-arm64.tar.gz"
      sha256 "508ce8a48aedf102fa735a65d994f310bfc50768336e6e1e9841255917481c1c"
    end
    on_intel do
      url "https://github.com/leeguooooo/discord-use/releases/download/v0.2.6/discord-use-darwin-x64.tar.gz"
      sha256 "43ef0876132639e095877c862fbfac335afbfe63a8aa8ef3f89230f80a3c77a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/discord-use/releases/download/v0.2.6/discord-use-linux-arm64.tar.gz"
      sha256 "d030f5d903da76d70fbd005ba509c2932ef611f9f296a64ea50cd415312e0b90"
    end
    on_intel do
      url "https://github.com/leeguooooo/discord-use/releases/download/v0.2.6/discord-use-linux-x64.tar.gz"
      sha256 "5fcb74d04adfe7f06078eb3d577d4a7d837f5024b6015086fa6cd1aabe4524a0"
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
