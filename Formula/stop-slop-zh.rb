class StopSlopZh < Formula
  desc "Finds the marks of machine writing in Chinese text"
  homepage "https://github.com/leeguooooo/stop-slop-zh"
  version "1.28.2"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v1.28.2/stop-slop-aarch64-apple-darwin.tar.gz"
      sha256 "420223c1cb0d8e25453a5bad85d457b211d134a2125ce9c167af3e04cdac7daa"
    end
    on_intel do
      url "https://github.com/leeguooooo/stop-slop-zh/releases/download/v1.28.2/stop-slop-x86_64-apple-darwin.tar.gz"
      sha256 "4c198d486251928b34f58a1e46c5cbda1cb4d851bfb7742a605b7e91baaf9aba"
    end
  end

  def install
    libexec.install "stop-slop"
    (bin/"stop-slop").write <<~SH
      #!/bin/sh
      # Homebrew owns this copy: its own updater would leave a second one beside it.
      # opt stays the same path after an upgrade, so what remembers it goes on working.
      if [ "${1:-}" = upgrade ]; then
        case " $* " in
          *" --check "*) ;;
          *) echo "Installed with Homebrew. Run: brew upgrade stop-slop-zh" >&2; exit 1 ;;
        esac
      fi
      exec "#{opt_libexec}/stop-slop" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stop-slop --version")
  end
end
