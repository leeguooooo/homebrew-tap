#!/bin/sh
# Brings the Shikigami formula and cask to the newest release that is complete. Run by .github/workflows/shikigami.yml.
# Every file is downloaded and compared with the checksum published beside it before a version is written.
set -eu
cd "$(dirname "$0")"
repo=leeguooooo/shikigami
base=${SHIKIGAMI_RELEASES:-https://github.com/$repo/releases/download} # tests: a local place
# Older ones write into Homebrew's own folders when they update themselves.
least=0.83.0
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

list() {
  if [ -n "${SHIKIGAMI_LIST:-}" ]; then cat "$SHIKIGAMI_LIST"; else
    curl -fsSL -H 'accept: application/vnd.github+json' ${GITHUB_TOKEN:+-H "authorization: Bearer $GITHUB_TOKEN"} "https://api.github.com/repos/$repo/releases?per_page=100"
  fi
}
list > "$tmp/list"
# newest <prefix of the tag> <files, with @ for the version>: the highest version that has all of them
newest() {
  jq -r --arg p "$1" --arg need "$2" '
    [.[] | select((.draft or .prerelease) | not) | select(.tag_name | test("^" + $p + "[0-9]+\\.[0-9]+\\.[0-9]+$"))
      | (.tag_name | ltrimstr($p)) as $v | [.assets[].name] as $has
      | select($need | gsub("@"; $v) | split(" ") | all(. as $f | $has | index($f) != null)) | $v]
    | sort_by(split(".") | map(tonumber)) | last // ""' "$tmp/list"
}
older() { [ "$1" != "$2" ] && [ "$(printf '%s\n%s\n' "$1" "$2" | sort -t. -k1,1n -k2,2n -k3,3n | head -1)" = "$1" ]; }
has() { sed -n 's/^  version "\(.*\)"$/\1/p' "$1" 2>/dev/null || true; }
sum() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1; }
# take <tag> <file> <file with checksums>: prints the checksum once it is right
take() {
  curl -fsSL "$base/$1/$2" -o "$tmp/$2"
  curl -fsSL "$base/$1/$3" -o "$tmp/sums"
  want=$(awk -v f="$2" '{ sub(/^\*/, "", $2) } $2 == f { print $1 }' "$tmp/sums")
  got=$(sum "$tmp/$2")
  [ -n "$want" ] && [ "$want" = "$got" ] || { echo "$1/$2: checksum mismatch" >&2; exit 1; }
  rm "$tmp/$2"
  echo "$got"
}

v=$(newest v 'shikigami-darwin-arm64.tar.gz shikigami-darwin-arm64.tar.gz.sha256 shikigami-darwin-x64.tar.gz shikigami-darwin-x64.tar.gz.sha256 shikigami-linux-arm64.tar.gz shikigami-linux-arm64.tar.gz.sha256 shikigami-linux-x64.tar.gz shikigami-linux-x64.tar.gz.sha256')
if [ -z "$v" ] || older "$v" "$least"; then echo "shikigami ${v:-none}: waiting for $least"; exit 0; fi
now=$(has Formula/shikigami.rb)
# Those for the Mac signed with the app's certificate come some minutes after the release, by hand (app/sign-cli.sh there).
# macOS keeps what the user allowed them over updates. Until they are there, and where they never come, it is the usual ones.
signed=
if [ "$(newest v 'shikigami-darwin-arm64-signed.tar.gz shikigami-darwin-arm64-signed.tar.gz.sha256 shikigami-darwin-x64-signed.tar.gz shikigami-darwin-x64-signed.tar.gz.sha256')" = "$v" ]; then signed=-signed; fi
# Not only upwards: a release that was taken back is a draft, and the one before it counts again. Nobody who has it is moved back.
if [ "$now" != "$v" ] || { [ -n "$signed" ] && ! grep -q -e -signed.tar.gz Formula/shikigami.rb; }; then
  for t in "darwin-arm64$signed" "darwin-x64$signed" linux-arm64 linux-x64; do
    s=$(take "v$v" "shikigami-$t.tar.gz" "shikigami-$t.tar.gz.sha256")
    eval "$(echo "${t%-signed}" | tr - _)=$s"
  done
  mkdir -p Formula
  cat > "$tmp/new" <<EOF
class Shikigami < Formula
  desc "Answers your chats while you are away and wakes agent sessions on replies"
  homepage "https://github.com/$repo"
  version "$v"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/v$v/shikigami-darwin-arm64$signed.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/v$v/shikigami-darwin-x64$signed.tar.gz"
      sha256 "$darwin_x64"
    end
  end
  on_linux do
    on_arm do
      url "$base/v$v/shikigami-linux-arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/v$v/shikigami-linux-x64.tar.gz"
      sha256 "$linux_x64"
    end
  end

  def install
    bin.install "shikigami"
    bin.install_symlink "shikigami" => "shiki"
  end

  def caveats
    if OS.mac?
      return if (HOMEBREW_PREFIX/"Caskroom/shikigami-app").exist?

      return <<~EOS
        The Mac app, if you did not name it too:
          brew install --cask --adopt leeguooooo/tap/shikigami-app
      EOS
    end

    <<~EOS
      Teach Claude Code, Codex and Pi to use it:
        shikigami skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shikigami --version")
  end
end
EOF
  mv "$tmp/new" Formula/shikigami.rb
  echo "shikigami $v"
fi

a=$(newest app-v 'shikigami-@.dmg SHA256SUMS')
now=$(has Casks/shikigami-app.rb)
if [ -n "$a" ] && [ "$now" != "$a" ]; then
  s=$(take "app-v$a" "shikigami-$a.dmg" SHA256SUMS)
  mkdir -p Casks
  cat > "$tmp/new" <<EOF
cask "shikigami-app" do
  version "$a"
  sha256 "$s"

  url "$base/app-v#{version}/shikigami-#{version}.dmg"
  name "Shikigami"
  desc "Shows and controls Shikigami, which answers your chats while you are away"
  homepage "https://github.com/$repo"

  auto_updates true
  depends_on formula: "leeguooooo/tap/shikigami"
  depends_on macos: :ventura

  app "Shikigami.app"

  uninstall quit: "com.leeguooooo.shikigami.app"

  # Chats and records are in ~/.shikigami. They belong to the command and stay.
  zap trash: [
    "~/Library/Application Support/Shikigami",
    "~/Library/Logs/Shikigami",
    "~/Library/Preferences/com.leeguooooo.shikigami.app.plist",
    "~/Library/Saved Application State/com.leeguooooo.shikigami.app.savedState",
  ]

  caveats <<~EOS
    Open Shikigami and press Start.
    打开「式神」，点「开始」。
  EOS
end
EOF
  mv "$tmp/new" Casks/shikigami-app.rb
  echo "shikigami-app $a"
fi
