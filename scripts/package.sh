#!/bin/sh
# Builds the app and packs it for a release: dist/Matteframe-aarch64-apple-darwin.zip and .sha256.
set -eu
cd "$(dirname "$0")/.."

scripts/bundle.sh
zip=Matteframe-aarch64-apple-darwin.zip
rm -rf dist
mkdir dist
ditto -c -k --keepParent build/Matteframe.app "dist/$zip"
(cd dist && shasum -a 256 "$zip" | tee "$zip.sha256")
