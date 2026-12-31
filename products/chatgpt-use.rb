# repo: chatgpt-use
class ChatgptUse < Formula
  desc "Lets agents and scripts use your own ChatGPT in the browser"
  homepage "https://github.com/leeguooooo/chatgpt-use"
  version "@VERSION@"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v@VERSION@/chatgpt-use-darwin-arm64.tar.gz"
      sha256 "@SHA256:chatgpt-use-darwin-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v@VERSION@/chatgpt-use-darwin-x64.tar.gz"
      sha256 "@SHA256:chatgpt-use-darwin-x64.tar.gz@"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v@VERSION@/chatgpt-use-linux-arm64.tar.gz"
      sha256 "@SHA256:chatgpt-use-linux-arm64.tar.gz@"
    end
    on_intel do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v@VERSION@/chatgpt-use-linux-x64.tar.gz"
      sha256 "@SHA256:chatgpt-use-linux-x64.tar.gz@"
    end
  end

  def install
    libexec.install "chatgpt-use"
    (bin/"chatgpt-use").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade chatgpt-use" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/chatgpt-use" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chatgpt-use --version")
  end
end
