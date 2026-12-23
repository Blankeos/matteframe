#!/bin/sh
# Prints the Homebrew cask for a release. Usage: scripts/cask.sh VERSION SHA256
set -eu
version=$1
sha=$2
cat <<EOF
cask "matteframe" do
  version "$version"
  sha256 "$sha"

  url "https://github.com/Blankeos/matteframe/releases/download/v#{version}/Matteframe-aarch64-apple-darwin.zip"
  name "Matteframe"
  desc "Exact 16:9, vertical or square guide for screen recording"
  homepage "https://github.com/Blankeos/matteframe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Matteframe.app"

  uninstall quit: "ai.blankeos.matteframe"

  zap trash: "~/Library/Preferences/ai.blankeos.matteframe.plist"

  caveats <<~EOS
    Matteframe is not notarized by Apple, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
    macOS asks again after each update.
  EOS
end
EOF
