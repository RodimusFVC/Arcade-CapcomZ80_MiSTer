<p align="center">
  <img src="Useful Information/1942.png" width="260">
  <img src="Useful Information/Vulgus.png" width="260">
  <img src="Useful Information/ExedEyes.png" width="260">
  <img src="Useful Information/Commando.png" width="260">
  <img src="Useful Information/GunSmoke.png" width="260">
  <img src="Useful Information/PirateShipHigemaru.png" width="260">
  <img src="Useful Information/SectionZ.png" width="260">
  <img src="Useful Information/LegendaryWings.png" width="260">
  <img src="Useful Information/Trojan.png" width="260">
  <img src="Useful Information/Avengers.png" width="260">
  <img src="Useful Information/FireBall.png" width="260">
  <img src="Useful Information/BlackTiger.png" width="260">
  <img src="Useful Information/1943.png" width="260">
  <img src="Useful Information/1943Kai.png" width="260">
  <img src="Useful Information/1943MarkII.png" width="260">
  <img src="Useful Information/HyperDyneSideArms.png" width="260">
  <img src="Useful Information/TurtleShip.png" width="260">
  <img src="Useful Information/Dyger.png" width="260">
  <img src="Useful Information/TwinFalcon.png" width="260">
</p>

<h1 align="center">CapcomZ80 FPGA Core</h1>

<p align="center">
  Arcade hardware implementation for MiSTer FPGA
</p>

---

## Overview

FPGA implementation of **1942 (1984)** and the other Capcom Z80 games of 1984-1992, on ten arcade boards: 1942, Vulgus,
Exed Exes, Commando, Gun.Smoke, Pirate Ship Higemaru, Legendary Wings (also Section Z, Trojan, Avengers and FM Work's
Fire Ball), Black Tiger, 1943 and Side Arms (also Philko's Turtle Ship, Dyger and Twin Falcons). One core runs them all;
the `.mra` you launch selects the game and its board.

This core targets MiSTer FPGA and aims for accurate gameplay behavior, video timing, and sound reproduction.

---

## Core Information

| Field        | Value |
|--------------|--------|
| Core Name    | CapcomZ80 |
| Developer    | Capcom (Philko, FM Work) |
| Players      | 1–2 (by game) |

## Games

19 games, plus 66 other versions in `_alternatives`:

| Game | Year | Genre | MAME set | Other versions (`_alternatives`) |
|------|------|-------|----------|----------------------------------|
| 1942 | 1984 | Shooter | `1942` | 1942 (Bootleg On Vulgus Hardware), 1942 (First Version), 1942 (Revision A), 1942 (Revision A, Bootleg), 1942 (Tecfri PCB, Bootleg?), 1942 (Williams Electronics License), Supercharger 1942 |
| Vulgus | 1984 | Shooter | `vulgus` | Mach-9 (Bootleg Of Vulgus), Vulgus (Japan?), Vulgus (Set 2) |
| Exed Exes | 1985 | Shooter | `exedexes` | Savage Bees |
| Commando | 1985 | Shooter | `commando` | Commando (Bootleg Set 1), Commando (Bootleg Set 2), Commando (Bootleg Set 3), Commando (US Set 1), Commando (US Set 2), Mercenario (Bootleg Of Commando), Senjou No Ookami (Japan), Space Invasion (Bootleg), Space Invasion (Europe) |
| Gun.Smoke | 1985 | Shooter | `gunsmoke` | Gun.Smoke (Germany, 1985-11-15, Censored), Gun.Smoke (Japan, 1985-11-15), Gun.Smoke (USA And Canada, 1985-11-15, Set 1), Gun.Smoke (USA And Canada, 1985-11-15, Set 2), Gun.Smoke (USA And Canada, 1986-01-20), Gun.Smoke (USA And Canada, 1986-04-08), Gun.Smoke (World, 1985-11-15) (Bootleg) |
| Pirate Ship Higemaru | 1984 | Maze | `higemaru` | – |
| Section Z | 1985 | Shooter | `sectionz` | Section Z (Japan, Rev. A) |
| Legendary Wings | 1986 | Shooter | `lwings` | Ares No Tsubasa (Japan, Rev. A), Ares No Tsubasa (Japan, Rev. B), Legendary Wings (Bootleg), Legendary Wings (US) |
| Trojan | 1986 | Fighter | `trojan` | Tatakai No Banka (Japan), Tatakai No Banka (Japan, Old Ver.), Trojan (Bootleg), Trojan (Location Test), Trojan (Romstar, Set 1), Trojan (Romstar, Set 2), Trojan (US Set 2) |
| Avengers | 1987 | Fighter | `avengers` | Avengers (US), Avengers (US, Rev. A), Avengers (US, Rev. C), Hissatsu Buraiken (Japan, Bootleg), Hissatsu Buraiken (Japan, Rev. A) |
| Fire Ball | 1992 | Platform | `fball` | – |
| Black Tiger | 1987 | Platform | `blktiger` | Black Dragon (Bootleg), Black Dragon (Japan), Black Tiger (Bootleg Set 1), Black Tiger (Bootleg Set 2), Black Tiger (US, Older), Black Tiger / Black Dragon (Mixed Bootleg?) |
| 1943: The Battle Of Midway | 1987 | Shooter | `1943` | 1943: Battle Of Midway (Bootleg, Hack Of Japan Set), 1943: Midway Kaisen (Bootleg), 1943: Midway Kaisen (Japan), 1943: Midway Kaisen (Japan, No Protection Hack), 1943: Midway Kaisen (Japan, Rev B), 1943: The Battle Of Midway (US), 1943: The Battle Of Midway (US, Rev C) |
| 1943 Kai: Midway Kaisen | 1987 | Shooter | `1943kai` | – |
| 1943: The Battle Of Midway Mark II | 1987 | Shooter | `1943mii` | – |
| Hyper Dyne Side Arms | 1986 | Shooter | `sidearms` | Hyper Dyne Side Arms (Japan, 861128), Hyper Dyne Side Arms (US, 861128), Hyper Dyne Side Arms (US, 861202) |
| Turtle Ship | 1988 | Shooter | `turtship` | Turtle Ship (Japan), Turtle Ship (Korea), Turtle Ship (Korea, 88/9), Turtle Ship (Korea, Older) |
| Dyger | 1989 | Shooter | `dyger` | Dyger (Korea, Set 2) |
| Twin Falcons | 1989 | Shooter | `twinfalc` | Whizz |

---

## Controls

Default MiSTer gamepad mapping:

| Games | D-Pad / Joystick | A | B | X | Y | Select | Start | Right Shoulder | Left Shoulder |
|-------|------------------|---|---|---|---|--------|-------|----------------|---------------|
| 1942, Vulgus, Exed Exes, Commando, Section Z, Legendary Wings, Trojan, Avengers, Fire Ball, Black Tiger, 1943, 1943 Kai, 1943 Mark II, Twin Falcons | Move (8-way) | Fire | Button 2 | – | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Side Arms, Turtle Ship, Dyger | Move (8-way) | Fire | Button 2 | Button 3 | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Gun.Smoke | Move (8-way) | Shoot Right | – | Shoot Up | Shoot Left | Insert Coin | 1 Player Start | 2 Player Start | Pause |
| Pirate Ship Higemaru | Move (4-way) | Fire | – | – | – | Insert Coin | 1 Player Start | 2 Player Start | Pause |

---

## Features

- Arcade-accurate CPU timing
- High score saving support
- Flip Screen option: the whole picture turned 180° in the core (HDMI and analog)
- MiSTer-compatible .mra provided
- Verified ROM definitions with checksums

---

## ROM Requirements

ROM files are **not included**.

To use this arcade core, you must provide legally obtained ROM files.

To simplify setup:

- `.mra` files are provided in the **Releases** section.
- The `.mra` specifies all required ROM files along with checksums.
- The ROM `.zip` filename corresponds to the naming convention used by the MAME project.

For setup instructions and environment configuration, refer to:

MiSTer Arcade ROM guide:  
https://github.com/MiSTer-devel/Main_MiSTer/wiki/Arcade-Roms

---

## Installation

1. Copy the core `.rbf` file to your MiSTer `/_Arcade/cores` folder.
2. Copy the `.mra` files to your MiSTer `/_Arcade` folder, including the `_alternatives` folder (other versions of
   the games).
3. Place the appropriate ROM `.zip` files in your `/games/mame` directory.
4. Launch the core from the MiSTer Arcade menu.

---

## Legal Notice

This project contains **no copyrighted game data**.

Users are responsible for obtaining and using ROM files in accordance with applicable laws.

Do not request ROM files in issues or discussions.

---

## Credits

FPGA core development: RodimusFVC  
Original arcade games © Capcom, Philko, FM Work
