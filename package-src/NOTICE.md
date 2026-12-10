# Dome Romantik runner (SF3500) - notices

This package contains no part of the game Dome Romantik. It runs the game file you provide yourself.

## What is in here
- `domeromantik.mipsel`: the Godot Engine 3.5.3 (stable) with two additions for the Datafrog SF3500:
  a software 2D renderer (`drivers/sw/`) and a platform layer (`platform/sf3500/`). Godot is MIT licensed
  (Copyright (c) 2007-2022 Juan Linietsky, Ariel Manzur; Copyright (c) 2014-2022 Godot Engine contributors);
  its licence and third-party notices (FreeType, libpng, libwebp, zlib, PCRE2, stb_vorbis, and others) are in `licenses/`.
- The platform layer's display, sound and pad glue is derived from TreeFrogUI's SF3000 patches, distributed under
  GPL-compatible terms.
- The additions by AthruZ (Kryptikone316) are under the MIT licence (`licenses/Port-LICENSE.txt`). The complete source of
  `domeromantik.mipsel` is public (see the source link in the setup guide), so the binary can be rebuilt and checked.
- The settings screen uses the 8x8 bitmap font `font8x8_basic` by Daniel Hepper, public domain (`licenses/font8x8.txt`).
- Box art `boxart.png` is fan-made artwork that uses no game assets.

## Not in here
Dome Romantik was made by Bippinbits (René Habermann) with Godot. The game download states no licence for its
graphics, music or sound, so the game is not distributed with this port; download it from its authors' page.
This is an unofficial, fan-made port.
