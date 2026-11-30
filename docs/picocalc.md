# PicoCalc with Raspberry Pi Zero 2 W

These instructions target 32-bit Raspberry Pi OS Lite (Trixie) with a working
320×320 PicoCalc X11/Openbox desktop and keyboard. Start X the same way you do
for other graphical games. Run the launcher from a terminal inside Openbox.

## Build on the Pi

```sh
sudo apt update
sudo apt install git build-essential cmake libsdl2-dev
cd ~
git clone -b picocalc-square https://github.com/xsephironx/d2r-re-imagination-zero2w.git
cd d2r-re-imagination-zero2w
cmake -S . -B build-picocalc -DCMAKE_BUILD_TYPE=Release
cmake --build build-picocalc --target d2port --parallel 1
./build-picocalc/d2port --selftest
```

Compiling one file at a time limits peak RAM use. The self-test checks collision
and bot logic and works before importing game files.

## Copy the game data

On your Windows PC, follow the [Windows import instructions](../README.md#installing-on-windows)
through the English import step, using your installed copy of Diablo II:
Resurrected. From PowerShell in the extracted port folder containing the
imported `data` directory, run the following (substitute your Pi's IP address
if its hostname differs). SSH must be enabled on the Pi for this transfer.

```powershell
scp -r .\data seph@raspberrypi.local:~/d2r-re-imagination-zero2w/
scp .\idioma.txt seph@raspberrypi.local:~/d2r-re-imagination-zero2w/
```

You can also copy these with a USB drive. The final layout on the Pi should
include `~/d2r-re-imagination-zero2w/data/global` and `idioma.txt` alongside
`data`. A Linux PC importer produces the same files in
`batocera/ports/.data/d2port/`.

## Play

```sh
cd ~/d2r-re-imagination-zero2w
./scripts/play-picocalc.sh
```

Choose a single-player game in the menu. The default view fills the square LCD with a
320×320 crop at one game pixel per LCD pixel. Text is 2.5 times as tall as
in the full-frame view. Use WASD for menu selection and movement. Tap or
hold the arrow keys to pan across the original layout, including the HUD at
the bottom. Press Z for a 4:3 overview with every panel visible. Press Z
again to return to the centered square view. The launcher defaults to a 16-bit output texture.
Saves go to `~/.local/share/d2port/save` with the default XDG settings.

| Action | Player 1 keys |
|---|---|
| Move or navigate menus | W, A, S, D |
| Confirm, interact, primary attack | Space |
| Other equipped actions | E, R, F |
| Sprint | Hold Left Shift while moving |
| Inventory, skills, character stats | I, T, G |
| Belt slots | 1 through 4 |
| Automap | Tab |
| Back, pause | Backspace, Esc respectively |

The engine prints FPS and time spent drawing and presenting every five seconds.
For a performance log, run `./scripts/play-picocalc.sh 2>&1 | tee ~/d2port.log`
and play in a populated area. The first hardware checks are menu readability,
keyboard response, memory use during area changes, and sustained gameplay FPS.
