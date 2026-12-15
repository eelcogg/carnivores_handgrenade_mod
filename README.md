# Carnivores Hand Grenade Mod

<img align="right" width="100" alt="Hand Grenade menu icon" src="images/HandGrenade.png">

**Looking to take down big game? Tired of guns that require skill and expect you to actually aim?**

Have you ever lined up the perfect shot, held your breath, squeezed the trigger… and missed an animal the size of a school bus?

**Boy, do we have a product for you!**

Introducing the **Hand Grenade** for *Carnivores: Dinosaur Hunter HD*. Why settle for missing one dinosaur at a time when you could miss an entire herd?

Available now for **zero credits**. That’s right, folks. For less than the price of a single pistol round, you too can turn a relaxing afternoon of hunting into a mass extinction event.

**Hand Grenade Mod v0.17.2** · **PC port 2.7.0**

[**Download ArcGrenadeWorld.zip**](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/ArcGrenadeWorld.zip) · [Get the 2.7.0 PC port](https://github.com/DinoHunter213/Carnivores-Modding-API/releases/tag/v2.7.0)

## See it in action

[![Animated preview of both hunts. Click for the video with sound.](images/field-test.gif)](https://github.com/eelcogg/carnivores_handgrenade_mod/blob/main/media/Field-Test.mp4)

[**▶ Watch with sound**](https://github.com/eelcogg/carnivores_handgrenade_mod/blob/main/media/Field-Test.mp4) · 23 seconds · 720p · 6.4 MB · [Original MP4 (39 MB)](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/media/Carnivores-Highlights.mp4)

First, the hunter takes down a dinosaur. Then a tree takes down the hunter.

![Rendered animation poses showing the hunter holding the grenade, pulling the ring and throwing](images/Throw-poses.png)

## But wait, there’s more!

- **Area damage!** Finally, a hunting accessory for people who consider “somewhere over there” a perfectly good answer to “Where’s the vital organ?”
- **Real 3D physics!** It bounces off trees, sinks in water and occasionally comes back to see how you’re doing.
- **Premium sound effects!** Enjoy the metallic ping, the clatter of that first landing on dry ground and the unmistakable sound of every dinosaur on the island cancelling its plans.
- **A complimentary 2.5 seconds to reconsider!** The countdown starts at release. If you’re still too close when it goes off, well... 

**Already own a dinosaur call?** Great news! This does the opposite. Animals as far away as you can see can hear the explosion and run for their lives. Press **F1** to adjust the hearing range and choose which species flee.

## Installation

1. Download [**ArcGrenadeWorld.zip**](https://github.com/eelcogg/carnivores_handgrenade_mod/raw/main/ArcGrenadeWorld.zip) and leave it zipped.
2. Put it in the `mods` folder next to `carnivores.exe`. If you’re upgrading, replace the previous ZIP and disable any older Arc Grenade variants.
3. Restart the game, open **MODS** and enable **Hand Grenade Mod**.
4. Find **Hand Grenade** on the extra weapon selection page.

**Can I keep my regular guns?** Absolutely! Grenades occupy the pistol slot, so your trusty sidearm will have to sit this hunt out. You can pair them with any other weapon.

## Community release v0.17.2

Same gameplay as v0.17.1, packaged for the community catalogue with the permanent ID `hand_grenade` and Mod API 7. Install only one copy. If you already have Arc Grenade World, disable the older version before enabling this one.

### Credits and reuse

Original mod code, models, textures and animations by eelcogg, created with AI assistance, are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The three audio clips are edits of [Grenade Sound Effect (NO Copyright) by The Audio Horizon SFX](https://www.youtube.com/watch?v=UYqNUo7GioU), used separately under the creator’s unrestricted royalty-free terms. See [credits](mod/CREDITS.txt).

## What’s new in v0.17.1

The hunter now holds and throws the grenade with the right hand while the left pulls the ring. Timing and sound effects are unchanged.

## For the curious

The [mod directory](mod/) contains the unpacked download. [main.lua](mod/main.lua) handles gameplay. The [content folder](mod/content/) contains the menu entry and the hidden entities that give the grenade and explosion their 3D models.

To package your edits, copy the contents of `mod/` into a folder named `hand_grenade` and zip that folder.

Built with the [Carnivores Modding API](https://dinohunter213.github.io/Carnivores-Modding-API/). The animation preview above is a model render.
