class ChatgptUse < Formula
  desc "Lets agents and scripts use your own ChatGPT in the browser"
  homepage "https://github.com/leeguooooo/chatgpt-use"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v0.2.1/chatgpt-use-darwin-arm64.tar.gz"
      sha256 "174e7c59c97000b7be604628a86dd25ee488fe27e80cf5a4e774308652285e81"
    end
    on_intel do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v0.2.1/chatgpt-use-darwin-x64.tar.gz"
      sha256 "551b43608a223bfdb0babf64696b6506895595809cf834751ba4d3a18f235ce1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v0.2.1/chatgpt-use-linux-arm64.tar.gz"
      sha256 "ecd931cdbcf054687b0ad96e4ddc1b6b5b2dbcdff4fde9856c66d35461d3ca8d"
    end
    on_intel do
      url "https://github.com/leeguooooo/chatgpt-use/releases/download/v0.2.1/chatgpt-use-linux-x64.tar.gz"
      sha256 "d2a31e4540d1c4f2d983c3fcacdf9e20b072d3b4b0206f0f82c507db96cf28d0"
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
