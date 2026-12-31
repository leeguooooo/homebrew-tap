#!/bin/sh
# Writes Formula/<name>.rb from products/<name>.rb for the latest release of each product.
# In a template, @VERSION@ is the release and @SHA256:<file>@ the checksum of one of its files.
# Every file is downloaded and compared with the checksum published beside it before anything is written.
# A product that fails is left as it was, and the others still go on. Run by .github/workflows/products.yml.
# Shikigami has its own update.sh.
set -eu
cd "$(dirname "$0")"
sum() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1; }

one() (
  set -eu
  name=$1
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  tag=$(curl -fsSL -H 'accept: application/vnd.github+json' ${GITHUB_TOKEN:+-H "authorization: Bearer $GITHUB_TOKEN"} \
    "https://api.github.com/repos/leeguooooo/$name/releases/latest" | jq -r .tag_name)
  echo "$tag" | grep -Eqx 'v[0-9]+\.[0-9]+\.[0-9]+(-[a-z0-9.]+)?' || { echo "$name: unexpected tag" >&2; exit 1; }
  v=${tag#v}
  sed "s/@VERSION@/$v/g" "products/$name.rb" > "$tmp/new"
  # Same version and same template: nothing to download.
  if [ -f "Formula/$name.rb" ]; then
    blank='s/sha256 "[^"]*"/sha256/'
    [ "$(sed "$blank" "$tmp/new")" != "$(sed "$blank" "Formula/$name.rb")" ] || exit 0
  fi
  for f in $(sed -n 's/.*@SHA256:\(.*\)@.*/\1/p' "$tmp/new"); do
    base="https://github.com/leeguooooo/$name/releases/download/$tag/$f"
    curl -fsSL "$base" -o "$tmp/file"
    want=$(curl -fsSL "$base.sha256" | awk 'NR == 1 { print $1 }')
    got=$(sum "$tmp/file")
    [ -n "$want" ] && [ "$want" = "$got" ] || { echo "$name $v: checksum mismatch for $f" >&2; exit 1; }
    sed "s/@SHA256:$f@/$got/" "$tmp/new" > "$tmp/next"
    mv "$tmp/next" "$tmp/new"
  done
  ! grep -q '@SHA256:\|@VERSION@' "$tmp/new"
  mkdir -p Formula
  cat "$tmp/new" > "Formula/$name.rb"
  echo "$name $v"
)

failed=
for t in products/*.rb; do
  name=$(basename "$t" .rb)
  # Not in a condition: that would switch off set -e inside.
  set +e; one "$name"; r=$?; set -e
  [ "$r" = 0 ] || failed="$failed $name"
done
[ -z "$failed" ] || { echo "failed:$failed" >&2; exit 1; }
