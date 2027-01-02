# modular_ww2

Modern firearms ported to Ratwood from [Temperance13](https://github.com/zeratino/TEMPERANCE13) at commit 90afddb.
Code is AGPL-3.0; Temperance's licence text and copyright notice are kept in LICENSE-TEMPERANCE13.

## Layout
- `code/__DEFINES/ww2_firearms.dm`: balance numbers and sound sets. Start here when tuning.
- `code/guns`: `_base.dm` holds behaviour, the other files are the weapons.
- `code/ammo`: bullets, casings, loose ammunition and internal magazines.
- `code/explosives.dm`: hand grenades, fragments, gas, and lit charges.
- `code/explosion_sounds.dm`: every explosion in the game sounds like its size, near and far. Fire magic keeps its own sounds.
- `code/casket`: the Ordinator Casket and the EXHUMATION suit. Spawn `/obj/item/storage/backpack/rogue/ordinator_casket`.
- `code/changeling`: tgstation's changeling, playable as a Wretch class. Only the Burn Parasite surgery (`burn_parasite.dm`) kills one for good. Its Cellular Emporium window is `tgui/packages/tgui/interfaces/CellularEmporium.tsx`.
- `code/hoard.dm`: what bandits buy from the Hoardmaster: every firearm, its ammunition at the merchant's prices, and explosives.
- `code/merchant_*.dm`: firearms at the plain SILVERFACE and ammunition at the GOLDFACE. Guns firing rounds weaker than 9mm are cheap, 9mm pistols cost a bit more, and everything stronger starts at 475. Each rolls up to 10% either way every round.
- `code/robots.dm`: machines with guns. An ambush is 10% likely to be one to three of them instead of the usual locals (`GLOB.robot_ambush_pct` in `code/modules/mob/living/ambush.dm`).
- `code/armor/sacrificial.dm`: armor that stops bullets but not thrusts. The Dye Station recolors its coats, scarves and linings.
- `code/ammo/ammo_pouch.dm`: the ammo pouch, and ammo belts and rigs that hold two or three times as much. Belts and rigs go in the belt slot or the cloak slot, one per person.
- `code/trenches.dm`: an entrenching tool, earthworks dug with any shovel, sandbags and barbed wire, sold under "Fortifications" at the GOLDFACE and free from the requisition machine. Unlike in Temperance, earthworks can be dug away, sandbags taken down and wire cut.
- `code/crossbow_bolts.dm`: crossbow bolts get through more armor than arrows do, but always less than a 7.62mmR. Mercenaries no longer start with crossbows; those who did have a rifle or carbine and an ammo pouch (`code/role_arms.dm`).
- `code/armed_ambushers.dm`: one in ten of the people who ambush travellers carries a gun of 9mm or less (`GLOB.armed_ambusher_pct`, same file). It is filthy, and empty once they drop it. The same goes for raiders in blockade contracts, with .22 and .380 guns only (`GLOB.armed_blockader_pct`).
- `code/expert_dodger.dm`: in light armor or none, Expert Dodgers run faster and some gunshots miss them.
- `code/blockhouse.dm`: the PILLBOX, a boss that only admins can spawn. Its shell, horn and loot are tuned at the top of the file.
- `code/guns/_base.dm` and `species.dm`: any modern gun that goes on the back can also be slung in the cloak slot (`slings_in_cloak_slot()`).
- `code/firearm_registry.dm`: firearms are paid for from the buyer's nervelock account, and each sale is logged with name, firearm and serial number for the steward's nerve master (`GLOB.ww2_firearm_registry`).
- `code/tax_stamp.dm`: the SILVERFACE sells guns, and the GOLDFACE ammunition, with a Crown serial number for 35% more; the BRASSFACE sells them without one for 10% more. Guns people arrive with carry the serial number too, except those of the Bathmaster and the Thug class. The bandits' hoard has none.
- `code/role_names.dm`: the modern name of each role. Only what players read changes; the code still goes by the old job titles. Sub-classes are renamed in their own job files, and hoardmaster.dm goes by the names of the bandit ones.
- `code/role_arms.dm`: each role's firearms skill, and the gun and ammunition it starts with. Edit the lists there, not the job files.
- `code/ammo/ammo_pouch.dm`: `/obj/item/storage/belt/rogue/pouch/ammo`, which holds only ammunition, the green ammo boxes, and the craftable ammo belts and rigs (`/obj/item/storage/belt/rogue/leather/ammo`). What fills each box is in `code/merchant_ammunition.dm`.
- `code/requisition.dm`: the Royal Armory's requisition machine. Everything it sends, and the cooldown after each order, is listed at the top.
- `code/testing.dm`: `/obj/structure/closet/crate/chest/ww2_test`, one of everything.

## Differences from Temperance
- Guns descend from `/obj/item/gun/ballistic/modern`, so bows, crossbows and runelocks are untouched.
- Armor has a `ballistic_rating` from 0 to 100, listed per piece in `code/armor/ratings.dm`: leather and padding up to 28, iron 35-40, steel, silver and gold 50-60, blacksteel and the antagonist sets 90. The rule is Temperance's: a bullet loses the rating minus its own `piercing`. `WW2_PIERCING_MULT` in `code/__DEFINES/ww2_firearms.dm` scales every bullet's piercing at once; it is 0.9.
- `code/trench.dm`: trenches dug with a middle click of any shovel, and the cover they give. Replaces the dig-and-refill loop that middle click had on dirt.
- The Maniac, in `code/modules/antagonists/roguetown/villain/maniac`, is Ratwood-Keep's. What had to differ: the curse that witnesses get is its own (`maniac_delusions.dm`), because Zizo's curse is something else here; the ending room is built when somebody wins (`maniac_room.dm`), because the underworld map is gone; the full-screen hallucinations are new drawings made from the Maniac's own sprites, as the old pictures were not free to copy; and the ending room has no revolver. `code/modules/events/antagonist/solo/maniac.dm` has weight 0, so he never rolls by himself.
- `code/machine_contracts.dm`: the machines as a foe for kill contracts and blockades in every region. At most `MACHINE_CONTRACT_MAX` at a time, in waves, for `MACHINE_CONTRACT_REWARD_MULT` times the pay. The PILLBOX and the BEAST are never sent.
- Wards that mages cast on themselves are rated 90 against bullets, like blacksteel (`code/armor/ratings.dm`), and have 900 integrity, or 1200 for Dragonhide and Crystalhide (`conjure_arcyne_ward.dm`).
- `code/armor/absorption.dm`: metal armor takes 25% (iron), 40% (steel) or 55% (blacksteel, sacrificial) off any damage that gets past it, except from bullets and mage spells. All armor but cloth, gold, the casket's and loadout reproductions has `ARMOR_INT_MULT` times its old integrity (`code/__DEFINES/roguetown/armor_defines.dm`).
- `code/spell_demolition.dm`: attack spells cast by players damage walls, doors and structures by tier: `WW2_WRECK_LIGHT`, `_MAJOR`, `_HEAVY` and `_ULTIMATE`. The list there says which spell is what (`wreck_damage`). Town machines and Arrow Wards are spared. Classes with mage aspects start without a gun (`code/role_arms.dm`).
- `code/spellpower.dm`: mage attack spells do the damage of a 7.62mmR round (`WW2_SPELL_DAMAGE`) and go by ballistic ratings instead of fire or blunt protection, which used to stop them completely. Volleys are set so that a whole one adds up to about the same. Only spells cast by players count. Spellblades, spellfists and miracles are untouched. Arrow Wards have 10000 integrity (`WW2_ARROW_WARD_INTEGRITY`).
- `code/splint.dm`: splints for broken arms and legs, and how a broken leg limps. Unlike in Ratwood, a broken leg still carries you. A broken arm is useless until splinted.
- `code/npc_toughness.dm`: humanlike NPCs take 20% more limb damage, bleeding, poison and suffocation than a player would. Raiders in ambushes and blockades have a 35% chance of iron armor and 15% of steel (`GLOB.raider_iron_pct`, `GLOB.raider_steel_pct`). Goblin plate matches sacrificial armor, see the bottom of `code/armor/sacrificial.dm`.
- `code/armor/gasmasks.dm`: Temperance's gas masks. They keep out every smoke and gas. One comes with each sacrificial armor stand, and the keep's armories have the rest.
- `code/armor/sacrificial.dm`: sacrificial armor for the wardens, city guard, temple and inquisition (ballistic rating 89, iron's melee protection except against thrusts, medium armor), anvil recipes for the cuirasses and helmets (two steel and one cured leather), the stands that hold a full set (`/obj/structure/mannequin/male/sacrificial/...`), and the craftable toiler's gambeson, bracers, gloves and boots. Three sets stand in each of their armories on Rockhill, and the keep armory has six city guard sets on its racks. Other maps have none until you place stands.
- One Firearms skill replaces Rifles, Pistols, Revolvers and Shotguns.
- `TRAIT_FUSILIER` works the action faster, in place of the unused `TRAIT_FIREARMS_EXPERT`.
- Rattlesnake handfuls had the wrong caliber (a557) and could not be refilled. Now a577.
- Distant gunfire no longer gets permanently louder with every shot.
- Firearms skill and Perception together decide how straight somebody shoots, which body part they hit and how fast they aim (`code/guns/marksmanship.dm`). This also covers the arquebus, handgonne and runelocks. Shots at the head, face or neck lose 8% of their chance per tile past 2, whatever the skill.
- Machine guns and submachine guns fire for as long as the button is held, and long bursts climb off target (`code/guns/automatic_fire.dm`). Temperance fired fixed bursts.
- Long guns parry at 3 and pistols at 1. Temperance's 10 made them better at parrying than any sword.
- A player's melee hit can cause a critical wound outright, by the same rule as a bullet (`MELEE_DEEP_WOUND_MULT` in `code/__DEFINES/roguetown/combat.dm`).
- Magazine-fed guns have magazines that come out. Temperance only topped them up.
- Bullet damage is higher than Temperance's. Even a stopped bullet does 5% of its damage as a bruise, most of which a gambeson or padded coif soaks up (`code/armor/padding.dm`). When a bullet gets through better armor, a gambeson or coif under it takes 10 to 30% off what is left. Mail is rated 15 higher against buckshot and fragments, and helmets 10 to 15 higher than other armor of the same metal. Armor from the loadout menu has none of these bonuses. Damage that gets past armor is also the percent chance of a critical wound, with no need to wear the body part down first. A torn heart knocks the victim out after 5 seconds and kills in about a minute, unless it is sewn or cauterized. Only rounds bigger than .45 ACP kill outright, by bursting the skull of a prone, dying or dead victim from an adjacent tile. Steel and better plays a helmet clang on the head and a plate hit elsewhere (`sound/is12`, see `CREDITS.md`); everything else makes a flesh hit. Shields block bullets by `ballistic_rating` in `code/armor/shields.dm`, not by coverage. Artery and fracture bleed rates in `code/datums/wounds` are Temperance's, which affects melee too. Limb health is 100. To keep up with guns, acolyte miracles heal 3 times as fast (`MIRACLE_HEALING_MULT`) and wounds close twice as fast from any kind of healing (`WOUND_HEALING_MULT`), both in `code/__DEFINES/ww2_firearms.dm`.
- Bullets fly at 50 tiles per second and suppress players they hit or pass within a tile of (`code/ammo/suppression.dm`). Speed and suppression are adapted from IS12-Warfare (https://github.com/Project-IS12/IS12-Warfare), AGPL-3.0.
- Guns wear as they fire, and worn guns jam (`code/guns/jamming.dm`, adapted from IS12-Warfare). Rack the gun to clear it; use a cloth on it to clean it. Revolvers and break-action guns never jam.
- Each shot lights up its surroundings and leaves smoke, sized by `muzzle_blast` in `code/guns/gun_effects.dm`. Sustained fire leaves a quiet ringing in the ears of the shooter and anyone within two tiles. It never muffles hearing or damages the ears.
- Grenade fragments do 45 damage with 9 piercing and lose 3 per tile, against Temperance's 70. One person takes at most 12 at point-blank. Gas does 10 toxin and 5 burn per breath, half of Temperance's toxin, because there are no gas masks here; holding your breath stops the toxin. Smoke only blocks vision, where Temperance's also made people drop what they held. Fuses last as long as the descriptions say. The stick grenade in `modular/timesoldier` now uses these fragments, so armor works against it.
- Some slung and held sprites are borrowed from similar guns, because Temperance has none for them.
- Machines keep Temperance's health, speed and loot, but fire this module's bullets, so they hit about twice as hard. They aim at the chest, and half of their shots stray, mostly to the limbs. The BEAST never ambushes. The BEHOLDER is not included. `icons/robots` also holds walkers that nothing uses yet.

- Changelings: powers that only make sense in space are gone (Technophagic Shriek, Digital Camouflage, Void Adaption, Defibrillator Grasp, brain-in-a-machine speech). Absorbing needs an aggressive grab on the neck. Lesser Form is a small rous, because there are no monkeys. An egg hatches into the likeness of its host. Reviving also regrows the head, because nobody lives without one here. Absorbed players talk to the hivemind from their body instead of a floating eye. Disguises never copy a player's OOC notes, explicit text or galleries.

## Not ported
Flare gun and 40mm launcher grenades, flamethrower, mounted machine guns, mines, and the arcing fire mode on the Eternal.
