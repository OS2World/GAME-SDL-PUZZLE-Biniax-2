# Biniax-2

## 1.30r4 (SDL3)

* **Ctrl+X** quits the game.
* **Alt+Enter** switches between full screen and window.

## 1.30 Release 3 (SDL3)

* This version uses SDL 3 instead of SDL 2. The DLLs it needs are in the release zip; the
  kLIBC runtime (`libcn0`, `libgcc1`) must be installed. Where this file still says SDL2
  below, it describes the earlier release.
* SDL3 for OS/2 is still an alpha port. Building needs the SDL3 tree in `LIBs/LIB-SDL3`
  next to this repository (see the makefile, `SDL3DIR`).
* Tried only in an ArcaOS virtual machine.


Biniax-2 is a game of logic and reaction. The 3 game modes allow you to play against the time, pure tactical play or challenge with a friend in a multiplayer game. Biniax series are also child-friendly games — no kills, no violence, no weapons.

![Biniax-2 ScreenShot](/doc/Biniax2.jpg)

## Version

**1.30 Release 2** — ArcaOS SDL2 port

## Game Modes

* **Realtime** — race against the scrolling field
* **Turn-based (Tactic)** — pure logic, no time pressure
* **Multiplayer** — two players on the same machine

## Controls

| Key | Action |
|-----|--------|
| Arrow keys / Numpad | Move player |
| W A S D | Move player 2 (multiplayer) |
| Enter | Confirm / select |
| Escape | Back / pause |
| Space | Shield (realtime mode) |
| Alt+Enter | Toggle fullscreen |
| Ctrl+X | Quit immediately |
| Page Up / Page Down | Scroll help text |

## ArcaOS Build

Requirements: GCC (EMX/InnoTekLIBC), SDL2, SDL2\_image, SDL2\_mixer.

```
compile.cmd
```

The build script sets the required WLINK environment variables and calls `make -f makefile.os2`.

Object files are written to `src/` and `src/desktop/`. The executable `biniax2.exe` is placed in the project root alongside the `data/` directory.

## Changes in 1.30 Release 2 (ArcaOS SDL2 port)

* Migrated from SDL 1.2 to SDL 2
* Window output scaled from native 800×600 to 1024×768 using a virtual back buffer and `SDL_BlitScaled`
* Alt+Enter toggles fullscreen at runtime (`SDL_WINDOW_FULLSCREEN_DESKTOP`)
* Ctrl+X exits immediately
* SDL2\_mixer used for sound effects and music (`.it` Impulse Tracker modules)
* Music loading is null-safe — graceful fallback if SDL2\_mixer was built without libmodplug/libopenmpt
* User files (config, save game, hall of fame) stored under `$XDG_CONFIG_HOME/biniax2/` or `$HOME/.config/biniax2/`
* Data files resolved relative to the executable path via `SDL_GetBasePath()`
* Added OS/2 `.def` file (`WINDOWAPI`) to suppress the console window
* Added `makefile.os2` and `compile.cmd` for ArcaOS builds
* Source tree reorganised under `src/`

## File Layout

```
biniax2.exe          Executable
data/
  graphics/          Sprites, backgrounds, font
  music/             *.it module music tracks
  sound/             *.wav sound effects
  text/              help.txt
src/
  biniax.c           Main game loop
  hof.c              Hall of fame
  tut.c              Tutorial
  *.h                Shared headers
  desktop/           SDL2 desktop back-end
    gfx.c/h          Graphics (window, rendering, particles)
    inp.c/h          Input (keyboard, mouse)
    snd.c/h          Sound (SDL2_mixer)
    sys.c/h          System (paths, file I/O, XDG)
    cfg.c/h          Config
    biniax2.def      OS/2 module definition
makefile.os2         OS/2 build rules
compile.cmd          ArcaOS build script
```

## License

ZLib license (Modified) — see `doc/LICENSE.txt`

## Links

* Original game: http://www.biniax.com/
* https://github.com/OS2World/GAME-SDL-PUZZLE-Biniax-2
