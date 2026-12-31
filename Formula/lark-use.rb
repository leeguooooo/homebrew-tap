class LarkUse < Formula
  desc "Extends lark-cli with what the Lark and Feishu API leaves out"
  homepage "https://github.com/leeguooooo/lark-use"
  version "0.6.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/lark-use/releases/download/v0.6.0/lark-use-darwin-arm64.tar.gz"
      sha256 "52ffe490b04f139fadd35dbca9277cd50a1a82134eb54b05b1ac64cdc322fe3e"
    end
    on_intel do
      url "https://github.com/leeguooooo/lark-use/releases/download/v0.6.0/lark-use-darwin-x64.tar.gz"
      sha256 "698ec1897829d6f073f989cb18bd69dd9a72d6850e7268bf3d7d23c4773723f2"
    end
  end

  def install
    libexec.install "lark-use"
    (bin/"lark-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade lark-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/lark-use" "$@"
    SH
    bin.install_symlink "lark-use" => "lark-cli-ext"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lark-use --version")
  end
end
