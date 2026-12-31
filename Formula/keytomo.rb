class Keytomo < Formula
  desc "Self-hosted personal password manager on your own Cloudflare account"
  homepage "https://keytomo.leeguoo.com"
  version "0.6.0-preview.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/leeguooooo/keytomo/releases/download/v0.6.0-preview.1/keytomo-darwin-arm64.tar.gz"
      sha256 "e6fdec9f0395bbf139ec4d8a9dbe54d665fad4dff83cc5f5af6fc51c4024e764"
    end
    on_intel do
      url "https://github.com/leeguooooo/keytomo/releases/download/v0.6.0-preview.1/keytomo-darwin-x64.tar.gz"
      sha256 "582bfeaeaa9780095d29008a24bba96eda6115958565fce333ee187762e8835e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/leeguooooo/keytomo/releases/download/v0.6.0-preview.1/keytomo-linux-arm64.tar.gz"
      sha256 "352b738a8fcfa5543dd2b3453ecd7b477b2c49f7fcccd0e9d409b9fa0cc3d6a8"
    end
    on_intel do
      url "https://github.com/leeguooooo/keytomo/releases/download/v0.6.0-preview.1/keytomo-linux-x64.tar.gz"
      sha256 "c2d8c4350856f28e8059f9d013b67c97ff22ae9bf94f81b515bbb0ce54442d56"
    end
  end

  def install
    libexec.install Dir["*"]
    # Not a symlink: the launcher finds its files from its own path. bwu stays with bitwarden-use.
    bin.write_exec_script libexec/"bin/keytomo"
  end

  def caveats
    <<~EOS
      Developer preview: use test data only.
      Free for personal and noncommercial use: #{opt_libexec}/LICENSE

      Start with:
        keytomo setup

      A server you create keeps its keys here. Back them up; Homebrew never removes them:
        ~/.local/share/keytomo/.local/cloud
    EOS
  end

  test do
    assert_match version.to_s, (libexec/"RELEASE").read
    assert_match "keytomo", shell_output("#{bin}/keytomo --lang en help")
  end
end
