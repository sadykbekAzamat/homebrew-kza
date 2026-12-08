#!/bin/sh
# Points Formula/kzrunb.rb at a KZA release: ./update.sh 0.6.1
# The tag v0.6.1 must already be on GitHub. Prints the new SHA-256; then test, commit, push.
set -eu

version=${1:?"usage: ./update.sh VERSION   (for example: ./update.sh 0.6.1)"}
version=${version#v}
url="https://github.com/sadykbekAzamat/kza/archive/refs/tags/v$version.tar.gz"
formula="$(dirname "$0")/Formula/kzrunb.rb"

archive=$(mktemp)
trap 'rm -f "$archive" "$formula.new"' EXIT
if ! curl -fsSL "$url" -o "$archive"; then
    echo "error: $url not found; push the tag first: git tag v$version && git push origin v$version" >&2
    exit 1
fi
if command -v shasum > /dev/null; then
    sha=$(shasum -a 256 "$archive" | cut -d ' ' -f 1)
else
    sha=$(sha256sum "$archive" | cut -d ' ' -f 1)
fi

# Only the two-space `  url "` and `  sha256 "` lines of the formula itself (bottle lines differ).
sed -e "s|^  url \".*\"|  url \"$url\"|" \
    -e "s|^  sha256 \".*\"|  sha256 \"$sha\"|" \
    "$formula" > "$formula.new"
mv "$formula.new" "$formula"

echo "kzrunb $version"
echo "  url    $url"
echo "  sha256 $sha"
if grep -q "bottle do" "$formula"; then
    echo "note: remove the old 'bottle do' block, its bottles are for the previous version" >&2
fi
