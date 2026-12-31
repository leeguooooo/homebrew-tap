class MessageUse < Formula
  desc "Reads iMessage and SMS, including verification codes"
  homepage "https://github.com/leeguooooo/message-use"
  version "0.1.7"
  license "MIT"

  url "https://github.com/leeguooooo/message-use/releases/download/v0.1.7/message-use-darwin-arm64.tar.gz"
  sha256 "457ef7d9063f5c2e721dfd4580b9cf6efb98e37825b980fc37d7c4e8b4f48366"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install "message-use"
    (bin/"message-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade message-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/message-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/message-use --version")
  end
end
