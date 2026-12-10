#!/bin/bash
# Stage the framework-only package (no game data) in package/: "Dome Romantik.sh" + domeromantik/
# usage: ./package.sh   (after building the engine in spine/, as build.sh does; SF3500_TC as for the build)
set -e
cd "$(dirname "$0")"
: "${SF3500_TC:?set SF3500_TC to the toolchain root}"
SPINE=${SPINE:-$PWD/spine}
OUT=$PWD/package
BIN=${BIN:-$SPINE/godot/bin/godot_sf3500.sf3500.opt.mips}
rm -rf "${OUT:?}/domeromantik" "${OUT:?}/Dome Romantik.sh"
mkdir -p "$OUT/domeromantik/gamedata" "$OUT/domeromantik/licenses"
"$SF3500_TC/bin/mips-mti-linux-gnu-strip" -o "$OUT/domeromantik/domeromantik.mipsel" "$BIN"
cp package-src/run.sh "$OUT/domeromantik/run.sh"; chmod +x "$OUT/domeromantik/run.sh"
cp package-src/game.ini package-src/keymap.ini package-src/nodes.ini package-src/ending_restart.gd package-src/README.txt package-src/NOTICE.md "$OUT/domeromantik/"
for f in package-src/boxart.png package-src/domeromantik-help.png; do [ ! -f "$f" ] || cp "$f" "$OUT/domeromantik/"; done
cp package-src/gamedata-README.txt "$OUT/domeromantik/gamedata/README.txt"
cp "$SPINE/godot/LICENSE.txt" "$OUT/domeromantik/licenses/Godot-LICENSE.txt"
cp "$SPINE/godot/COPYRIGHT.txt" "$OUT/domeromantik/licenses/Godot-COPYRIGHT.txt"
cp package-src/LICENSE "$OUT/domeromantik/licenses/Port-LICENSE.txt"
cp package-src/licenses/font8x8.txt "$OUT/domeromantik/licenses/font8x8.txt"
printf '#!/bin/sh\nset -eu\nexec /mnt/sdcard/roms/ports/domeromantik/run.sh "$@"\n' > "$OUT/Dome Romantik.sh"
chmod +x "$OUT/Dome Romantik.sh"
# the package must never hold game data
if find "$OUT" \( -name '*.pck' -o -name '*.x86_64' \) | grep -q .; then echo "game data found in the package" >&2; exit 1; fi
ls -la "$OUT/domeromantik"
