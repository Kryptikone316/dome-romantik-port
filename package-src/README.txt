Dome Romantik - runner for the Datafrog SF3500
==============================================

Dome Romantik is a game by Bippinbits (René Habermann) about digging for resources under a dome while the waves
of monsters come:  https://bippinbits.itch.io/dome-romantik

This port contains NO game data. It is only the engine side: a build of the open source Godot 3.5.3
engine for this handheld (no GPU here, so it draws in software), plus the launcher. You supply the game:

1. Download the Linux version from the itch.io page above (free).
2. Copy the file domeromantik_linux.x86_64 out of it into  roms/ports/domeromantik/gamedata/  on the card.
   (It is only read, never run or changed.)
3. Start "Dome Romantik" from the Ports list.

Controls
  D-pad            move
  A B X Y          dig / use / buy / accept (all the same key, Space)
  START            pause
  SELECT           back / cancel
  SELECT + START   leave the game at once
  START (ending)   on the ending screen: back to the title screen, to play again
  L1 or R1 (held)  mouse pointer: move it with the D-pad, A = left click, B = right click;
                   letting go of L1/R1 hides it again

The game hints on screen name the keyboard keys. The button layout can be changed in keymap.ini.
The game was made for keyboard and mouse. The buttons of the pause menu (difficulty, mute) and the link at the end are
mouse buttons: hold L1 or R1, move the pointer onto the button and press A. The pointer's behaviour is set in keymap.ini
(mouse_hold, mouse_left, mouse_right, mouse_speed).

Settings screen
  Before the game starts a small screen offers Start game, Sound On/Off and Exit. The choices are saved in settings.ini.
  Set show_menu=no in it to skip the screen; hold SELECT while the game starts to bring it back.

Files this port writes (in its own folder): save/, settings.ini, log.txt (last run), log.prev.txt.
Diagnostics: create an empty file named "debug" in this folder to get timing, memory and profile lines in log.txt.
