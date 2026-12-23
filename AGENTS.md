# Matteframe

A macOS menu bar app that marks an exact 16:9 area of the screen, or another shape such as 9:16 or 1:1, for recording. Written in Blood (pre-alpha; version pinned in `package.blood`). Keep it small: no virtual displays, resolution or brightness control.

## Commands

- `blood test`: unit tests. `blood check`: types only.
- `scripts/bundle.sh`: builds `build/Matteframe.app`. `just run` builds and opens it.
- `just tag [patch|minor|major]`: bumps the version, updates the changelog, commits, tags and pushes.

## Files

- `geometry.blood`: all the maths, with no system calls. Tested in `geometry_tests.blood`.
- `appkit.blood`: every AppKit, Carbon and Objective-C runtime binding.
- `overlay.blood`: the windows. `menu.blood`: the menu bar item. `prefs.blood`: saved choices.
- `app.blood`: launch, callbacks, hotkey, screen changes.
- `objc.m`: empty on purpose. Without an Objective-C object file the first message to AppKit aborts.

## Rules

- Never draw inside the frame. That is the promise to people recording, and the tests check it.
- Never leave an overlay that can't be closed: the menu, the hotkey and reopening the app must all work.
- No feature that needs a permission without asking first.
- `geometry` works in whole points from the top left. AppKit's origin is the bottom left; only `overlay.blood` converts.

## Blood traps met here

- A new selector, class or C function must also be listed under `symbols` in `package.blood`.
- A struct passed by value to C needs `move` on the parameter. Without it C receives a pointer.
- An object handle is a `@repr(transparent)` struct with one `priv` `u64` field. Without `priv` the error is only "unsupported effects".
- `@c_fn` callbacks can `provide` only extern services such as `Kit`, so state lives on the shared `NSApplication` and in the defaults.
- Blood's own `objc` package is refused as a dependency, because it needs `std.Unsafe`.

## Seeing other screens

Pretend part of the screen is another Mac's:

    build/Matteframe.app/Contents/MacOS/matteframe -simWidth 1512 -simHeight 982 -simTop 33 -simScale 2

`-place 1`, `-shape 1` and `-dim 2` override the saved choices for one run. The numbers are the codes in `prefs.blood`.

## Releasing

1. Push everything to `main`, then run `just tag`. Needs `git-cliff`, which lists the commits since the last tag in `CHANGELOG.md`. To write the notes by hand, commit a `## x.y.z` section first; it is kept.
2. The tag starts the Release workflow, which tests, builds and publishes the GitHub release. Then the Homebrew workflow writes `Casks/matteframe.rb` in `blankeos/homebrew-tap` from `scripts/cask.sh`.
3. If the Release workflow fails because GitHub has no Mac runner free, run `just publish` from the tagged commit. The Homebrew workflow still runs by itself.

The app is ad-hoc signed. Don't strip quarantine or tell people to turn off Gatekeeper.
