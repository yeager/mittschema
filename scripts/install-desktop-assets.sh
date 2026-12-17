#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/mittschema.svg" "$destination/share/icons/hicolor/scalable/apps/mittschema.svg"
install -Dm644 "$root/data/icons/se.danielnylander.mittschema.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.mittschema.svg"
install -Dm644 "$root/data/mittschema.desktop" "$destination/share/applications/mittschema.desktop"
install -Dm644 "$root/data/se.danielnylander.mittschema.desktop" "$destination/share/applications/se.danielnylander.mittschema.desktop"
