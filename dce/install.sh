#!/bin/sh
# Install dce from a release and check its checksum. POSIX sh: GitLab
# images often have no bash.
#
#   curl -fsSLO https://raw.githubusercontent.com/Big-Time-Data/homebrew-tools/main/dce/install.sh
#   sh install.sh
#
# DCE_VERSION         latest (default), X.Y.Z, vX.Y.Z, dce-vX.Y.Z, or a major such as v0
# DCE_INSTALL_DIR     default /usr/local/bin when it is writable, else ~/.local/bin
# DCE_RELEASE_REPO    default Big-Time-Data/homebrew-tools
# GITHUB_TOKEN        optional; raises the API rate limit for the release list
#
# The tag of a release is dce-vX.Y.Z. The script never reads the Latest release:
# it is the last mcpq release.
set -eu

repo=${DCE_RELEASE_REPO:-Big-Time-Data/homebrew-tools}
version=${DCE_VERSION:-latest}

die() {
  echo "install.sh: $*" >&2
  exit 1
}

case $(uname -s) in
  Linux) os=linux ;;
  Darwin) os=darwin ;;
  *) die "no dce build for $(uname -s); download one from https://github.com/$repo/releases" ;;
esac
case $(uname -m) in
  x86_64 | amd64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) die "no dce build for $(uname -m)" ;;
esac

# The Linux binary loads the polyglot library with the glibc loader, so it
# does not start on musl (decision 027).
if [ "$os" = linux ] && ls /lib/ld-musl-*.so.1 >/dev/null 2>&1; then
  case $arch in
    amd64) loader=/lib64/ld-linux-x86-64.so.2 ;;
    arm64) loader=/lib/ld-linux-aarch64.so.1 ;;
  esac
  [ -e "$loader" ] || die "dce needs glibc on Linux, and this system uses musl (Alpine). Use a glibc image, such as Debian, Ubuntu, or the uv image."
fi

if command -v curl >/dev/null 2>&1; then
  fetch() { curl -fsSL --retry 3 ${2:+-H "Authorization: Bearer $2"} -o "$1" "$3"; }
elif command -v wget >/dev/null 2>&1; then
  fetch() { wget -q ${2:+--header="Authorization: Bearer $2"} -O "$1" "$3"; }
else
  die "install curl or wget"
fi

# latest and a major version pick the highest stable dce-vX.Y.Z tag. The
# API lists the releases in pages of 100.
newest() {
  list=$(mktemp)
  tags=$(mktemp)
  page=1
  while [ "$page" -le 50 ]; do
    fetch "$list" "${GITHUB_TOKEN:-}" "https://api.github.com/repos/$repo/releases?per_page=100&page=$page" ||
      die "list the releases of $repo"
    # tr splits the JSON on commas and braces, so each field has its own line.
    # shellcheck disable=SC2020
    count=$(tr ',{' '\n\n' <"$list" | sed -n 's/^ *"tag_name": *"\(.*\)".*/\1/p' | tee -a "$tags" | wc -l | tr -d ' ')
    [ "$count" -gt 0 ] || break
    page=$((page + 1))
  done
  found=$(sed -n 's/^dce-v\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)$/\1/p' "$tags" |
    grep "^$1" | sort -t. -k1,1n -k2,2n -k3,3n | tail -n 1)
  rm -f "$list" "$tags"
  [ -n "$found" ] || die "no dce release of $repo matches $2"
  version=$found
}

case $version in
  latest) newest '' latest ;;
  v[0-9]*.*.* | dce-v[0-9]*.*.* | [0-9]*.*.*)
    version=${version#dce-}
    version=${version#v}
    ;;
  v[0-9]*)
    case ${version#v} in *[!0-9]*) die "DCE_VERSION must be latest, X.Y.Z, or a major such as v0; got $version" ;; esac
    newest "${version#v}\\." "$version"
    ;;
  *) die "DCE_VERSION must be latest, X.Y.Z, or a major such as v0; got $version" ;;
esac

base="https://github.com/$repo/releases/download/dce-v$version"

dir=${DCE_INSTALL_DIR:-}
if [ -z "$dir" ]; then
  if [ -w /usr/local/bin ]; then dir=/usr/local/bin; else dir=$HOME/.local/bin; fi
fi

asset=dce_${os}_${arch}.tar.gz
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fetch "$tmp/$asset" "" "$base/$asset" || die "download $base/$asset"
fetch "$tmp/checksums.txt" "" "$base/checksums.txt" || die "download $base/checksums.txt"

want=$(awk -v a="$asset" '$2 == a { print $1 }' "$tmp/checksums.txt")
[ -n "$want" ] || die "checksums.txt has no line for $asset"
if command -v sha256sum >/dev/null 2>&1; then
  got=$(sha256sum "$tmp/$asset" | awk '{ print $1 }')
else
  got=$(shasum -a 256 "$tmp/$asset" | awk '{ print $1 }')
fi
[ "$got" = "$want" ] || die "checksum of $asset does not match checksums.txt"

tar -xzf "$tmp/$asset" -C "$tmp" dce
mkdir -p "$dir"
cp "$tmp/dce" "$dir/dce.new"
chmod 0755 "$dir/dce.new"
mv "$dir/dce.new" "$dir/dce"
echo "dce $version installed in $dir/dce"
case ":$PATH:" in
  *":$dir:"*) ;;
  *) echo "add $dir to PATH" ;;
esac
