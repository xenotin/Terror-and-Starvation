# Credits for the WW2 module

Covers everything in `modular_ww2`, plus the changes this module makes to other files. The base game has its own license files.

## Code: GNU AGPL v3

| Source | What came from it |
|---|---|
| [Ratwood 2.0](https://github.com/Rotwood-Vale/Ratwood-2.0) | The base game |
| [TEMPERANCE13](https://github.com/zeratino/TEMPERANCE13) | The firearms, ammunition, magazines and gun stats; the grenades and charges in `code/explosives.dm`; the ammo pouch in `code/ammo/ammo_pouch.dm`; the machines in `code/robots.dm`; the earthworks, sandbags, barbed wire and entrenching tool in `code/trenches.dm`; the rule for subtracting armor from bullet damage; limb health; artery and fracture bleed rates |
| [tgstation](https://github.com/tgstation/tgstation) | The changeling in `code/changeling` and its Cellular Emporium; the MODsuit design that `code/casket` is modelled on; the balloon drop in `code/requisition.dm`, and the idea of free orders with a cooldown |
| [NovaSector](https://github.com/NovaSector/NovaSector) | The blue and green trail of the Warp power, from the drug "TWitch" |
| [IS12-Warfare](https://github.com/Project-IS12/IS12-Warfare) | Bullet speed and near-miss suppression, adapted in `code/ammo/suppression.dm`; gun condition and jams, adapted in `code/guns/jamming.dm`; how taking and slinging a gun sounds, adapted in `code/guns/handling.dm`; splints, adapted in `code/splint.dm`; dug trenches, reimagined in `code/trench.dm`; the idea of the barrage in `code/blockhouse.dm` |

New for this module: ballistic armor and shield ratings, bullet damage and penetration values, gunshot wounds, point-blank headshots, dragging guns between hands, and the inspection displays.

If you run a public server with this code, the AGPL requires you to offer players its full source, including your own changes.

## Sounds and icons: Creative Commons BY-SA 3.0

| Files | Source |
|---|---|
| Everything in `sound/` except `sound/airdrop_falling.ogg`, `sound/airdrop_landing.ogg`, `sound/is12`, `sound/casket`, `sound/changeling` and `sound/blockhouse` | TEMPERANCE13, from `sound/combat/Ranged`, `sound/misc`, `sound/items` and `sound/vo/mobs/robots` |
| Everything in `icons/` except those listed below | TEMPERANCE13, repacked into fewer files |
| `icons/robots/mech_infantry.dmi` | TEMPERANCE13, from `icons/roguetown/mob/robots`, unchanged. Made by the TEMPERANCE13 team and used with their permission |
| `icons/blockhouse/blockhouse.dmi` | Drawn for this module. The hull is repainted from a walker in `icons/robots/mech_infantry.dmi` |
| `icons/blockhouse/shell.dmi`, `shell_shadow.dmi` | Drawn for this module |
| `sound/blockhouse/foghorn.ogg` | Made for this module |
| Other files in `sound/blockhouse` | Ratwood 2.0's heavy footsteps, made louder. `shell_incoming` and `barrage_distant` are IS12-Warfare's `mortar_falling`, shortened, and `arty_distant`, made louder. Both fall under the permission below |
| `icons/fulton_balloon.dmi`, `sound/airdrop_falling.ogg`, `sound/airdrop_landing.ogg` | tgstation's fulton extraction pack |
| `icons/sacrificial.dmi`, `icons/sacrificial_onmob.dmi`, `icons/ammo_belts.dmi`, `icons/ammo_belts_onmob.dmi` | Chermaity, used with their permission. The dwarf versions were refitted from them for this module. Ask Chermaity before reusing these elsewhere |
| `icons/pellet.dmi` | Drawn for this module |
| `icons/casket/casket.dmi` | tgstation's "inquisitory" MODsuit, module, shield and surplus energy sword sprites, recolored and with the crosses redrawn as Algiz runes. Buttons, rune and blip drawn for this module |
| `icons/casket/damocles_left.dmi`, `damocles_right.dmi` | tgstation's surplus energy sword, recolored |
| Other files in `icons/casket` | Drawn for this module |
| `icons/changeling` | tgstation's changeling, headslug, bee and egg sprites. The armor and held sprites were refitted to Ratwood's bodies for this module |
| `sound/changeling` | tgstation. `changeling_absorb1` to `7` by sadboysuss (CC BY-SA). `goresplat` by ThefitzyG on Freesound (CC0). `blobattack` is "SlimeAtk.WAV" by Jamius on Freesound (CC BY 4.0) |
| `sound/casket`, except the two below | tgstation, from `sound/vehicles/mecha`, `sound/items/weapons` and `sound/machines/beep` |
| `sound/casket/horn.ogg` | Made for this module |
| `sound/casket/jetpack.ogg` | tgstation's `jet_ignite`, `jet_active` and `jet_off` joined together, by kyles on [Freesound](https://freesound.org/people/kyles/sounds/453408/) (CC0) |
| `icons/is12_bullet.dmi` | IS12-Warfare, see below |
| Plate hits (`sound/combat/hits/armor/plate_blunt`) | Ratwood 2.0 |

TEMPERANCE13, Ratwood 2.0 and tgstation publish their assets under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) unless otherwise indicated.

## Sounds and tracer from IS12-Warfare: used with permission

Everything in `sound/is12`, `icons/is12_bullet.dmi` and `icons/splint.dmi`, comes from [IS12-Warfare](https://github.com/Project-IS12/IS12-Warfare):

| Files | Used for |
|---|---|
| `helmhit1` to `helmhit5` | Bullets hitting steel or better on the head |
| `armorhit1` to `armorhit4` | Bullets hitting steel or better elsewhere |
| `bullethit2`, `bullethit3` | Bullets hitting flesh or softer armor |
| `miss1` to `miss4` | Near misses |
| `explosion_Small1` to `3`, `grenade_exp` | Small explosions, from their `sound/effects` and `sound/weapons` |
| `explosionfarnew`, `explosionfar`, `explosionsmallfarnew` | Distant explosions, from their `sound/effects` |
| `ear_ring` | Ringing ears after sustained fire, from their `sound/effects` |
| `gunpickup1` to `gunpickup3`, `gun_equip` | Taking a gun in hand, and slinging or holstering it, from their `sound/items` |
| `jam`, `unjam` | A gun jamming and being cleared, from their `sound/effects` |
| `icons/is12_bullet.dmi` | Bullet tracer, the `bullet` sprite from their `icons/obj/projectiles.dmi` |
| `trench_...` in `icons/trenches.dmi` | Trench floor and planks, the `trench` and `trench_side` sprites from their `icons/obj/warfare.dmi`, recolored |
| `icons/splint.dmi` | Splints, the `splint` sprite from their `icons/obj/items.dmi` |

IS12-Warfare gave this project permission to use them in December 2026. IS12-Warfare sampled audio from elsewhere, and who first recorded the sounds is not known.

These files are **not** covered by the CC BY-SA or AGPL licenses above. If you reuse this module in another project, ask IS12-Warfare yourself or replace them. If you made one of these and want it credited or removed, please contact this project.
- The Maniac antagonist: [Ratwood-Keep](https://github.com/Rotwood-Vale/Ratwood-Keep) at commit 74f55d7, AGPL-3.0. Its full-screen hallucination pictures are not included.
- `icons/husks.dmi`: made from this codebase's own body and skeleton sprites, with the raw patches of the husk sprites in [/tg/station](https://github.com/tgstation/tgstation) (`icons/mob/human/bodyparts.dmi`, CC BY-SA 3.0).
- The Sleeping Carp: adapted from [/tg/station](https://github.com/tgstation/tgstation) (`code/datums/martial/sleeping_carp.dm`), AGPL-3.0.
