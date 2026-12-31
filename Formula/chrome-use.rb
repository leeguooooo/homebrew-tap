class ChromeUse < Formula
  desc "Drives your real, logged-in Chrome from any AI agent"
  homepage "https://github.com/leeguooooo/chrome-use"
  version "1.7.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.12/chrome-use-darwin-arm64.tar.gz"
      sha256 "b2eaa493bf5284de395710c5ce8868d27373ddb65c158120ecf4974aa2b7e2ba"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.12/chrome-use-darwin-x64.tar.gz"
      sha256 "1dad649f8526968e5f4acd0748197ea9809c57b5a4d04ec86220403d60c7bca8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.12/chrome-use-linux-arm64.tar.gz"
      sha256 "cada775610fab129065de058c286fcf799b38a98b24ee3e35c096f868eedcfd0"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.12/chrome-use-linux-x64.tar.gz"
      sha256 "c26577ff5d4db487641f0d19a3397493181fe2e0cd6ca677df5ca0abc6d1cf38"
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
