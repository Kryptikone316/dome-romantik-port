# dome-romantik-port

[Dome Romantik](https://bippinbits.itch.io/dome-romantik) (Bippinbits, René Habermann) on the Datafrog SF3500 and the other
TreeFrogUI handhelds. An unofficial, fan-made port: it is not made, checked or endorsed by the game's makers.

**No game files are in this repository or in the package.** The port runs the game's own Linux download,
`domeromantik_linux.x86_64`, which each player gets from the game's page (free) and copies to the card. The file is only
read (the game inside it is loaded by the engine), never run or changed.

## What this is
The game is a Godot 3 project and the handheld has no GPU, so the port is Godot 3.5.3-stable itself, built for the device
with a software 2D renderer and an `sf3500` platform (display, sound and pad through the device's own drivers). That engine
work is the separate **spine** repository, [godot3-sf3500-spine](https://github.com/Kryptikone316/godot3-sf3500-spine),
pulled in here as `spine/` (the same code the Diver Down and Pocket Tactics ports use). This repository only holds what is
specific to Dome Romantik, in `package-src/`:

- `run.sh`: launcher script (finds the game file, shows the help screen if it is missing).
- `game.ini`: settings screen text and colours, and the frame: the game's 1920x1080 view is drawn as 640x360.
- `keymap.ini`: button layout (D-pad = arrows, A/B/X/Y = Space, START = P, SELECT = Escape) and the virtual mouse
  (hold L1 or R1, D-pad moves the pointer, A and B click), needed for the pause menu's buttons.
- `nodes.ini`, `ending_restart.gd`: changes made from outside, so the game file stays as its authors published it:
  larger text (three fonts), the title and ending labels moved up so they fit the screen, the ending's link button moved
  clear of the text, and START on the ending screen goes back to the title so the game can be played again.
- notices, licences, box art, help-screen QR.

`package.sh` stages the package (it refuses to include game data); `build.sh` builds the engine and calls it.

## Build
    git clone --recurse-submodules https://github.com/Kryptikone316/dome-romantik-port
    SF3500_TC=<Codescape MIPS toolchain root> PYTHON=<python3 with SCons> ./build.sh

Needs the MIPS toolchain used for the other ports (`bin/mips-mti-linux-gnu-gcc`, glibc 2.20 sysroot). The Godot source is
downloaded from the official 3.5.3-stable release (or give `GODOT_TARBALL`). The result is `package/domeromantik/`.

## Use
Copy `domeromantik_linux.x86_64` into `roms/ports/domeromantik/gamedata/`. Controls: D-pad moves, A/B/X/Y dig and use,
START pauses, SELECT goes back, L1/R1 + D-pad moves a pointer. See `package-src/README.txt`.

## Licence
MIT for the files here (`LICENSE`). Godot is MIT; its notices are in `package-src/licenses` and in the package.
See `package-src/NOTICE.md` for the notices and for what is not included.
