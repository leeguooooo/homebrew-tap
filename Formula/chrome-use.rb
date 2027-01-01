class ChromeUse < Formula
  desc "Drives your real, logged-in Chrome from any AI agent"
  homepage "https://github.com/leeguooooo/chrome-use"
  version "1.7.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.14/chrome-use-darwin-arm64.tar.gz"
      sha256 "e3062accb6b1673713bfc2a13286229eeecf4f9078f5a0a0ec9d1a9f5cdc962e"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.14/chrome-use-darwin-x64.tar.gz"
      sha256 "5a95712357056297f884bdeba291709bc9b33835ce19ca9732850515e7d3a605"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.14/chrome-use-linux-arm64.tar.gz"
      sha256 "b2e9f7e1ba70db4188e4c6b303ffbae130c1a65654eb04655c093f8ff3404732"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.14/chrome-use-linux-x64.tar.gz"
      sha256 "c2890bf28473ef1d3b5ef845ba0e879339be12199cff3496b5434ca060a1af61"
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
