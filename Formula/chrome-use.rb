class ChromeUse < Formula
  desc "Drives your real, logged-in Chrome from any AI agent"
  homepage "https://github.com/leeguooooo/chrome-use"
  version "1.7.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.15/chrome-use-darwin-arm64.tar.gz"
      sha256 "1d4908dab0ed146ae514ff8fce6f0000a346d7988f35cbe4fdaab121777bb14c"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.15/chrome-use-darwin-x64.tar.gz"
      sha256 "7ee4f62d1b55657d29685914392cffba03fb3002c06dbf5303595614bed76c7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.15/chrome-use-linux-arm64.tar.gz"
      sha256 "6fabc2af6031a3800d28782ff12c9976fdeb5babd45efbc04998d58f0b638d5b"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.15/chrome-use-linux-x64.tar.gz"
      sha256 "9648b134bbe7a2d32c47b0c290d1e0ca2de9323564bd896a27be94a1b2ec1c0f"
    end
  end

  def install
    if OS.mac?
      # From an app outside its usual folder it does not update itself.
      libexec.install "ChromeUse.app"
      (libexec/"bin").install_symlink libexec/"ChromeUse.app/Contents/MacOS/chrome-use"
    else
      (libexec/"bin").install "chrome-use"
    end
    # Its own mark for a build that it must not replace, looked for in every parent folder.
    (libexec/"CACHEDIR.TAG").write "Signature: 8a477f597d28d172789f06886806bc55\n"
    (bin/"chrome-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade chrome-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/bin/chrome-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chrome-use --version")
  end
end
