#!/bin/sh
# Builds build/Matteframe.app. Both the app's version and Blood's come from package.blood.
set -eu
cd "$(dirname "$0")/.."

PATH="$PATH:$HOME/.blood/bin"
command -v blood >/dev/null || { echo "Blood is not installed. See \"Build it yourself\" in the README." >&2; exit 1; }

version=$(sed -n 's/^    version: "\(.*\)"$/\1/p' package.blood)
app=build/Matteframe.app
rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"

blood build --release -o "$app/Contents/MacOS/matteframe"
cp assets/Matteframe.icns "$app/Contents/Resources/"
cp assets/Info.plist "$app/Contents/"
plutil -replace CFBundleShortVersionString -string "$version" "$app/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$version" "$app/Contents/Info.plist"

# Ad-hoc: seals the bundle, but names no developer. See "First launch" in the README.
codesign --force --sign - "$app"
codesign --verify --strict "$app"
echo "$app $version"
