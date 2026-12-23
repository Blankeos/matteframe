#!/bin/sh
# Redraws assets/Matteframe.icns from assets/icon.svg. Needs rsvg-convert (brew install librsvg).
set -eu
cd "$(dirname "$0")/../assets"
set_dir=$(mktemp -d)/Matteframe.iconset
mkdir "$set_dir"
for size in 16 32 128 256 512; do
  rsvg-convert -w "$size" -h "$size" icon.svg -o "$set_dir/icon_${size}x${size}.png"
  rsvg-convert -w $((size * 2)) -h $((size * 2)) icon.svg -o "$set_dir/icon_${size}x${size}@2x.png"
done
iconutil -c icns "$set_dir" -o Matteframe.icns
