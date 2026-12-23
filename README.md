# Matteframe

A simple 16:9 guide for screen recording on a Mac.

MacBook screens are taller than 16:9, so a full-screen recording gets black bars or loses its edges. Matteframe marks the part of your screen that is exactly 16:9. Line your windows up inside it, then crop OBS to match.

![The 16:9 frame on a 14-inch MacBook Pro screen, with the rest dimmed](assets/screenshot.png)

- **Nothing to edit out.** The line and the dimming sit only outside the frame, so they are gone once OBS is cropped.
- **Stays out of the way.** It floats above every app and Space, and clicks go straight through it.
- **Small.** Under 200 KB, no permissions, no Dock icon, idle when idle.

## Install

Needs an Apple silicon Mac with macOS 15 or later.

```sh
brew install --cask blankeos/tap/matteframe
```

## Build it yourself

You need the Xcode Command Line Tools and [Blood](https://github.com/anomalyco/blood). Then:

```sh
git clone https://github.com/Blankeos/matteframe && cd matteframe
scripts/bundle.sh && open build/Matteframe.app
```

An app you build on your own Mac opens without the warning.

## License

[MIT](LICENSE). Not affiliated with OBS or Apple.
