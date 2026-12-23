default:
    just --list

[doc('Build and open the app')]
run: bundle
    open build/Matteframe.app

test:
    blood test

[doc('Build build/Matteframe.app')]
bundle:
    scripts/bundle.sh

[doc('Redraw the app icon from assets/icon.svg')]
icon:
    scripts/icon.sh

[doc('Tag the version in package.blood and publish it')]
release:
    scripts/release.sh
