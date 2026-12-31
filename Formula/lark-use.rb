class LarkUse < Formula
  desc "Extends lark-cli with what the Lark and Feishu API leaves out"
  homepage "https://github.com/leeguooooo/lark-use"
  version "0.6.1"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/lark-use/releases/download/v0.6.1/lark-use-darwin-arm64.tar.gz"
      sha256 "27f1947685f7be92769cc50c2c7ceaa9a70689cac7f52aadaf91776b0092a149"
    end
    on_intel do
      url "https://github.com/leeguooooo/lark-use/releases/download/v0.6.1/lark-use-darwin-x64.tar.gz"
      sha256 "066f12fd19cdce2fa27e716f78013e48a7a662f2c7686c78031a7683f8f39555"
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
