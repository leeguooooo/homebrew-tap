#!/bin/sh
# Writes Formula/<name>.rb from products/<name>.rb, and Casks/<name>.rb from products/casks/<name>.rb,
# for the latest release of each product. "# repo:" in a template names the repository if it is not <name>.
# In a template, @VERSION@ is the release and @SHA256:<file>@ the checksum of one of its files, which is
# downloaded and compared with the published one. @SOURCE@ is the checksum of GitHub's own source archive.
# A product that fails is left as it was, and the others still go on. Run by .github/workflows/products.yml.
# Shikigami has its own update.sh.
set -eu
cd "$(dirname "$0")"
sum() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1; }

one() (
  set -eu
  template=$1 out=$2
  name=$(basename "$template" .rb)
  repo=$(sed -n '1s/^# repo: //p' "$template")
  repo=${repo:-$name}
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  tag=$(curl -fsSL -H 'accept: application/vnd.github+json' ${GITHUB_TOKEN:+-H "authorization: Bearer $GITHUB_TOKEN"} \
    "https://api.github.com/repos/leeguooooo/$repo/releases/latest" | jq -r .tag_name)
  echo "$tag" | grep -Eqx 'v[0-9]+\.[0-9]+\.[0-9]+(-[a-z0-9.]+)?' || { echo "$name: unexpected tag" >&2; exit 1; }
  v=${tag#v}
  sed -e '1{/^# repo: /d;}' -e "s/@VERSION@/$v/g" "$template" > "$tmp/new"
  # Same version and same template: nothing to download.
  if [ -f "$out" ]; then
    blank='s/sha256 "[^"]*"/sha256/'
    [ "$(sed "$blank" "$tmp/new")" != "$(sed "$blank" "$out")" ] || exit 0
  fi
  for f in $(sed -n 's/.*@SHA256:\(.*\)@.*/\1/p' "$tmp/new"); do
    base="https://github.com/leeguooooo/$repo/releases/download/$tag"
    curl -fsSL --retry 3 "$base/$f" -o "$tmp/file"
    if curl -fsSL --retry 3 "$base/$f.sha256" -o "$tmp/sum" 2>/dev/null; then
      want=$(awk 'NR == 1 { print $1 }' "$tmp/sum")
    else
      curl -fsSL --retry 3 "$base/SHA256SUMS" -o "$tmp/sum"
      want=$(awk -v f="$f" '{ sub(/^\*/, "", $2) } $2 == f { print $1 }' "$tmp/sum")
    fi
    got=$(sum "$tmp/file")
    [ -n "$want" ] && [ "$want" = "$got" ] || { echo "$name $v: checksum mismatch for $f" >&2; exit 1; }
    sed "s/@SHA256:$f@/$got/" "$tmp/new" > "$tmp/next"
    mv "$tmp/next" "$tmp/new"
  done
  if grep -q '@SOURCE@' "$tmp/new"; then
    curl -fsSL --retry 3 "https://github.com/leeguooooo/$repo/archive/refs/tags/$tag.tar.gz" -o "$tmp/file"
    sed "s/@SOURCE@/$(sum "$tmp/file")/" "$tmp/new" > "$tmp/next"
    mv "$tmp/next" "$tmp/new"
  fi
  ! grep -q '@SHA256:\|@VERSION@\|@SOURCE@' "$tmp/new"
  mkdir -p "$(dirname "$out")"
  cat "$tmp/new" > "$out"
  echo "$name $v"
)

failed=
for t in products/*.rb products/casks/*.rb; do
  name=$(basename "$t" .rb)
  case "$t" in products/casks/*) out=Casks/$name.rb ;; *) out=Formula/$name.rb ;; esac
  # Not in a condition: that would switch off set -e inside.
  set +e; one "$t" "$out"; r=$?; set -e
  [ "$r" = 0 ] || failed="$failed $name"
done
[ -z "$failed" ] || { echo "failed:$failed" >&2; exit 1; }
