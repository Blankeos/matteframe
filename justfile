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

[doc('Bump the version, tag it and release (patch, minor or major)')]
tag bump="":
    scripts/tag_and_release.sh {{ bump }}

[doc('Publish the current tag from this Mac, when GitHub has no Mac runner free')]
publish:
    scripts/publish.sh
