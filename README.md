# Carnivores Hand Grenade Mod

<img align="right" width="100" alt="Hand Grenade menu icon" src="images/HandGrenade.png">

You spent twenty minutes crouching in a fern. You checked the wind. You bought the cover scent. A Stegosaurus finally stepped into the clearing.

Then you remembered what you put in the pistol slot.

**Arc Grenade World v0.17.1** brings the hand grenade to *Carnivores: Dinosaur Hunter HD* on the **2.7.0 PC port**. It’s free in the hunt menu. The ferry back to camp may be a little awkward.

[**Download ArcGrenadeWorld.zip**](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/ArcGrenadeWorld.zip) · [Get the 2.7.0 PC port](https://github.com/DinoHunter213/Carnivores-Modding-API/releases/tag/v2.7.0)

![Rendered animation poses showing the hunter holding the grenade, pulling the ring and throwing](images/Throw-poses.png)

## Field report from an unusually quiet island

**09:14:00** — A metallic ping. A beautiful throw. Excellent form.

**09:14:01** — A distinct clatter from the wrong side of a tree.

**09:14:02.5** — Every animal in sight has somewhere else to be.

**09:14:03** — The trophy room remains exactly as you left it.

## What to expect

- **A proper 3D grenade.** It tumbles, bounces off scenery and sinks in water. That tree you thought was just decoration has an important supporting role.
- **Three sound cues.** You’ll hear the throw, the first landing on dry ground and the explosion. Occasionally, the second one sounds alarmingly close.
- **A 2.5-second countdown from release.** The blast can kill your hunter too. The game even has a special message for the occasion.
- **A very effective way to find out how many dinosaurs were hiding nearby.** By default, animals across your viewing distance can hear the blast. Press **F1** to adjust the hearing range and choose which species flee.

## Installation

1. Download [**ArcGrenadeWorld.zip**](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/ArcGrenadeWorld.zip) and leave it zipped.
2. Put it in the `mods` folder next to `carnivores.exe`. If you’re upgrading, replace the previous ZIP and disable any older Arc Grenade variants.
3. Restart the game, open **MODS** and enable **Arc Grenade World**.
4. Find **Hand Grenade** on the extra weapon selection page.

**Packing tip** — The grenade shares the pistol slot, so you’ll have to choose between them. You can still bring the double-barrel shotgun in case the island gets too quiet again.

You’ll need your own game data. This mod targets *Dinosaur Hunter HD* on the 2.7.0 PC port. It hasn’t been tested with *Ice Age* or the original 1999 *Carnivores 2*.

## What’s new in v0.17.1

The hunter now holds and throws the grenade with the right hand while the left pulls the ring. Timing and sound effects are unchanged. Any remaining errors in judgment are yours.

## For the curious

The [mod directory](mod/) contains the unpacked download. [main.lua](mod/main.lua) handles gameplay. The [content folder](mod/content/) contains the menu entry and the hidden entities that give the grenade and explosion their 3D models.

To package your edits, zip the contents of `mod/` with `mod.json` and `main.lua` at the archive root.

Built with the [Carnivores Modding API](https://dinohunter213.github.io/Carnivores-Modding-API/). The animation preview above is a model render.
