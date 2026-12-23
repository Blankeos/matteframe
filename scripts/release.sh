#!/bin/sh
# Tags the version in package.blood and pushes it. The Release workflow does the rest.
set -eu
cd "$(dirname "$0")/.."

version=$(sed -n 's/^    version: "\(.*\)"$/\1/p' package.blood)
fail() { echo "$1" >&2; exit 1; }

[ "$(git branch --show-current)" = main ] || fail "Not on main."
[ -z "$(git status --porcelain)" ] || fail "Commit or stash your changes first."
grep -q "^## $version\$" CHANGELOG.md || fail "CHANGELOG.md has no \"## $version\" section."
git fetch -q origin main --tags
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || fail "main and origin/main differ. Push first."
if git rev-parse -q --verify "refs/tags/v$version" >/dev/null; then fail "v$version is already tagged."; fi

blood test
git tag -a "v$version" -m "v$version"
git push origin "v$version"
echo "https://github.com/Blankeos/matteframe/actions"
