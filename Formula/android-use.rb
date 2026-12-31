class AndroidUse < Formula
  desc "Lets AI agents drive a real Android phone"
  homepage "https://github.com/leeguooooo/android-use"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/android-use/releases/download/v0.8.0/android-use-darwin-arm64.tar.gz"
      sha256 "cd7632a3d878ee87cbf0c51ef2783e4897c07596142a590f83b7075d1201dca3"
    end
    on_intel do
      url "https://github.com/leeguooooo/android-use/releases/download/v0.8.0/android-use-darwin-x64.tar.gz"
      sha256 "2d334ea07547066021dba5131f06f8f52ffa06e293a02abb20c226a4e8e58a08"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/leeguooooo/android-use/releases/download/v0.8.0/android-use-linux-x64.tar.gz"
      sha256 "4cb6ddc97237e2a7ab40f7373cb72310e69be27a441cb38af7f659ab00018f39"
    end
  end

  def install
    libexec.install "android-use"
    (bin/"android-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade android-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/android-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/android-use --version")
  end
end
