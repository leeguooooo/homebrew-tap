class ChromeUse < Formula
  desc "Drives your real, logged-in Chrome from any AI agent"
  homepage "https://github.com/leeguooooo/chrome-use"
  version "1.7.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.17/chrome-use-darwin-arm64.tar.gz"
      sha256 "d264080864413dff53842468cf3f96b3889e310dfa21e256069cd60716a43508"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.17/chrome-use-darwin-x64.tar.gz"
      sha256 "68b95a03c8709227951b29e85b05f0de3f5e2886207c9103dead9bdb9d2f75a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.17/chrome-use-linux-arm64.tar.gz"
      sha256 "786d39f4ced6df84692eb131c23077da3bc098fe16ea309763bd8ab5555b56fc"
    end
    on_intel do
      url "https://github.com/leeguooooo/chrome-use/releases/download/v1.7.17/chrome-use-linux-x64.tar.gz"
      sha256 "bd04ae061ab4316da083166e7d4c5c757afee56414f6045733116f225573bc83"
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
