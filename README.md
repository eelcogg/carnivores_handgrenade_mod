# Carnivores Hand Grenade Mod

<img align="right" width="100" alt="Hand Grenade menu icon" src="images/HandGrenade.png">

**Arc Grenade World v0.17.1** adds a free Hand Grenade entry to the weapon menu in *Carnivores: Dinosaur Hunter HD* for the **2.7.0 PC port**. You can carry it alongside the double-barrel shotgun. It shares the pistol slot, so choose either the pistol or the grenade for each hunt.

[**Download ArcGrenadeWorld.zip**](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/ArcGrenadeWorld.zip) · [Get the 2.7.0 PC port](https://github.com/DinoHunter213/Carnivores-Modding-API/releases/tag/v2.7.0)

![Rendered preview of the first-person hand animation](images/Throw-poses.png)

**New in v0.17.1** — The right hand now holds and throws the grenade while the left hand pulls the ring. Timing and sound effects are unchanged.

## Installation

1. Download **ArcGrenadeWorld.zip** using the link above. Keep the ZIP intact.
2. Place it in the `mods` folder next to `carnivores.exe`. If upgrading, replace the previous ZIP and disable any older Arc Grenade variants.
3. Restart the game, open **MODS**, and enable **Arc Grenade World**.
4. Look for **Hand Grenade** on the additional weapon selection page.

The game and its data are required separately. This package targets Dinosaur Hunter HD on the PC port. It has not been tested with Ice Age or the 1999 release.

## In the hunt

- The first-person animation hands off to a 3D object that bounces on terrain and sinks in water.
- Separate audio cues play during the throw, on the first dry landing, and at detonation.
- The 2.5-second countdown starts at release. The blast can kill the hunter at close range.
- The explosion alerts animals across the viewing distance. Open **F1** to adjust the hearing range and individual species’ flee settings.

## Mod files

The [mod directory](mod/) contains the unpacked files from the download. [main.lua](mod/main.lua) handles gameplay and [content](mod/content/) contains the menu entry and supporting entities. To package local edits, zip the contents of the mod directory with `mod.json` and `main.lua` at the archive root.

Built using the [Carnivores Modding API](https://dinohunter213.github.io/Carnivores-Modding-API/). The preview above is a model render.
