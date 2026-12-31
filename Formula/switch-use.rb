class SwitchUse < Formula
  desc "Controls a Nintendo Switch from the command-line"
  homepage "https://github.com/leeguooooo/switch-use"
  version "0.2.6"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/switch-use/releases/download/v0.2.6/switch-use-darwin-arm64.tar.gz"
      sha256 "b374c635939baa83182ceafcf89b61b826ff5dcf09e409ebe5428b7f4a42e5ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/switch-use/releases/download/v0.2.6/switch-use-linux-arm64.tar.gz"
      sha256 "5811ed7f75f970bdb8dac6fec28f24d5327170a6565d8ded3af76544c53343b7"
    end
    on_intel do
      url "https://github.com/leeguooooo/switch-use/releases/download/v0.2.6/switch-use-linux-x64.tar.gz"
      sha256 "21eba21d30d36ef182a0ffe7207ea98a0e49890633f7a344571b9edee60629da"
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
