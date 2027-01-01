// Guns, ammunition and grenades that bandits buy from the Hoardmaster with favor.
// The groups are not called "Firearms" and "Ammunition", because those are GOLDFACE's and bandits would pay its prices.
// What the player reads is set by category_names on the Hoardmaster.

/datum/supply_pack/rogue/bandit_arms
	crate_name = "Gifts of Thunder"
	crate_type = /obj/structure/closet/crate/chest/merchant
	not_in_public = TRUE
	static_cost = TRUE

/// Guns and explosives always cost exactly what is written here. Ammunition rolls up to 10% either way every round, like the merchant's.
/datum/supply_pack/rogue/bandit_arms/New()
	. = ..()
#ifndef TESTSERVER
	if(static_cost)
		cost = initial(cost)
#endif

/datum/supply_pack/rogue/bandit_arms/firearm
	group = "BanditFirearms"

/// The same prices as the merchant's, in merchant_ammunition.dm. Change both together.
/datum/supply_pack/rogue/bandit_arms/ammunition
	group = "BanditAmmunition"
	static_cost = FALSE

/datum/supply_pack/rogue/bandit_arms/explosive
	group = "BanditExplosives"

// ---------- Pistols

/datum/supply_pack/rogue/bandit_arms/firearm/harland
	name = "SiR 'Harland' Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/harland)

/datum/supply_pack/rogue/bandit_arms/firearm/jackal
	name = "SPR 'Jackal' Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/jackal)

/datum/supply_pack/rogue/bandit_arms/firearm/fury
	name = "XOZ 'Fury' Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/fury)

/datum/supply_pack/rogue/bandit_arms/firearm/luger
	name = "KR 'Confessor' Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/luger)

/datum/supply_pack/rogue/bandit_arms/firearm/offiseroluger
	name = "ZOM 'Galinha' Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/offiseroluger)

/datum/supply_pack/rogue/bandit_arms/firearm/infiltrator
	name = "KR 'Infiltrator' One-Use Pistol"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/infiltrator)

/datum/supply_pack/rogue/bandit_arms/firearm/broomhandle
	name = "KR 'Trenchsweeper' Heavy Pistol"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/broomhandle)

/datum/supply_pack/rogue/bandit_arms/firearm/artyluger
	name = "KR 'Preacher' Stocked Pistol"
	cost = 320
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/artyluger)

/datum/supply_pack/rogue/bandit_arms/firearm/commandant
	name = "ANL 'Liberation' Machine Pistol"
	cost = 400
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/commandant)

/datum/supply_pack/rogue/bandit_arms/firearm/mpcolt
	name = "MP 'Certain Fury' Carbine"
	cost = 440
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/mpcolt)

/datum/supply_pack/rogue/bandit_arms/firearm/risvocarb
	name = "KAR 'Marland' Carbine"
	cost = 480
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/risvocarb)

// ---------- Revolvers

/datum/supply_pack/rogue/bandit_arms/firearm/mercy
	name = "LC 'Mercy' Revolver"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/revolver/mercy)

/datum/supply_pack/rogue/bandit_arms/firearm/snub
	name = "'Land' Snubnose Revolver"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/revolver/snub)

/datum/supply_pack/rogue/bandit_arms/firearm/pace
	name = "'Pace' Prairie Revolver"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/revolver/pace)

/datum/supply_pack/rogue/bandit_arms/firearm/webley
	name = "'Kesha' Break Open Revolver"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/revolver/webley)

/datum/supply_pack/rogue/bandit_arms/firearm/grandmaster
	name = "'Garland' Service Revolver"
	cost = 280
	contains = list(/obj/item/gun/ballistic/modern/revolver/grandmaster)

/datum/supply_pack/rogue/bandit_arms/firearm/judge
	name = "TYK 'Judge' Revolving Rifle"
	cost = 320
	contains = list(/obj/item/gun/ballistic/modern/revolver/judge)

// ---------- Rifles

/datum/supply_pack/rogue/bandit_arms/firearm/perserdun
	name = "SKT 'Order' Bolt Action Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/perserdun)

/datum/supply_pack/rogue/bandit_arms/firearm/springfield
	name = "MFG 'Springer' Bolt Action Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/springfield)

/datum/supply_pack/rogue/bandit_arms/firearm/enfield
	name = "FKZ 'Flicker' Bolt Action Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/enfield)

/datum/supply_pack/rogue/bandit_arms/firearm/lebel
	name = "SOG 'Regal' Bolt Action Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/lebel)

/datum/supply_pack/rogue/bandit_arms/firearm/leverleg
	name = "'Mare' Baye VII Sawn-off Lever Action"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/leverleg)

/datum/supply_pack/rogue/bandit_arms/firearm/leveraction
	name = "'Ark' Kaye XLVII Lever Action Rifle"
	cost = 320
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/leveraction)

/datum/supply_pack/rogue/bandit_arms/firearm/rattlesnake
	name = "BRH 'Rattlesnake' Breech Rifle"
	cost = 400
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/rattlesnake)

/datum/supply_pack/rogue/bandit_arms/firearm/mondragon
	name = "YKA 'Dragoon' Suppressed Rifle"
	cost = 480
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/mondragon)

/datum/supply_pack/rogue/bandit_arms/firearm/reaper
	name = "GRD 'Reaper' Semi-Automatic Rifle"
	cost = 480
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/reaper)

/datum/supply_pack/rogue/bandit_arms/firearm/patience
	name = "AMR 'Patience' Anti-Materiel Rifle"
	cost = 1200
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/patience)

/datum/supply_pack/rogue/bandit_arms/firearm/lewis
	name = "KR 'Leonard' Light Machine Gun"
	cost = 2000
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/lewis)

/datum/supply_pack/rogue/bandit_arms/firearm/dp47
	name = "RSV 'Redeemer' Light Machine Gun"
	cost = 2000
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/dp47)

// ---------- Shotguns

/datum/supply_pack/rogue/bandit_arms/firearm/sawedoff
	name = "TIZ 'Persuader' Pocket Shotgun"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/revolver/sawedoff)

/datum/supply_pack/rogue/bandit_arms/firearm/doublebarrel
	name = "'Ranger' Double Barrel Shotgun"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/revolver/doublebarrel)

/datum/supply_pack/rogue/bandit_arms/firearm/risvon
	name = "RTK 'Hero' Shotgun"
	cost = 320
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/risvon)

/datum/supply_pack/rogue/bandit_arms/firearm/levershotgun
	name = "MNZ 'Hare' Lever Action Shotgun"
	cost = 400
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/levershotgun)

/datum/supply_pack/rogue/bandit_arms/firearm/eternal
	name = "PAX 'Eternal' Shotgun"
	cost = 480
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/eternal)

/datum/supply_pack/rogue/bandit_arms/firearm/auto5
	name = "AO-5 'Gloria' Shotgun"
	cost = 560
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/auto5)

/datum/supply_pack/rogue/bandit_arms/firearm/auto8
	name = "AO-8 'Willbreaker' Shotgun"
	cost = 720
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/auto8)

// ---------- Ammunition

/datum/supply_pack/rogue/bandit_arms/ammunition/pistol_clip
	name = "Pistol Clip, 9mm (7)"
	cost = 10
	contains = list(/obj/item/ammo_box/modern/clip/pistol)

/datum/supply_pack/rogue/bandit_arms/ammunition/jackal
	name = "Jackal Magazine, .22 LR (7)"
	cost = 10
	contains = list(/obj/item/ammo_box/magazine/modern/jackal)

/datum/supply_pack/rogue/bandit_arms/ammunition/fury
	name = "Fury Magazine, .45 ACP (7)"
	cost = 16
	contains = list(/obj/item/ammo_box/magazine/modern/fury)

/datum/supply_pack/rogue/bandit_arms/ammunition/luger
	name = "KRL Magazine, 9mm (9)"
	cost = 14
	contains = list(/obj/item/ammo_box/magazine/modern/luger)

/datum/supply_pack/rogue/bandit_arms/ammunition/cfmag
	name = "Certain Fury Magazine, .45 ACP (15)"
	cost = 26
	contains = list(/obj/item/ammo_box/magazine/modern/cfmag)

/datum/supply_pack/rogue/bandit_arms/ammunition/mercy_handful
	name = "Mercy Handful, .22 LR (7)"
	cost = 8
	contains = list(/obj/item/ammo_box/modern/handful/mercy)

/datum/supply_pack/rogue/bandit_arms/ammunition/snub
	name = "Snubnose Speedloader, .380 (6)"
	cost = 13
	contains = list(/obj/item/ammo_box/modern/speedloader/snub)

/datum/supply_pack/rogue/bandit_arms/ammunition/magnum
	name = "Revolver Speedloader, .44 (6)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/speedloader/magnum)

/datum/supply_pack/rogue/bandit_arms/ammunition/judge_handful
	name = "Judge Handful, .45 LC (6)"
	cost = 14
	contains = list(/obj/item/ammo_box/modern/handful/judge)

/datum/supply_pack/rogue/bandit_arms/ammunition/rifle_handful
	name = "Rifle Handful, 7.62mmR (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/rifle)

/datum/supply_pack/rogue/bandit_arms/ammunition/broomhandle_clip
	name = "Trenchsweeper Clip, 7.62mmR (5)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/clip/broomhandle)

/datum/supply_pack/rogue/bandit_arms/ammunition/reaper_clip
	name = "Reaper Clip, 7.62mmR (5)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/clip/reaper)

/datum/supply_pack/rogue/bandit_arms/ammunition/riflelp_handful
	name = "Low Powder Handful, 7.62 LP (5)"
	cost = 13
	contains = list(/obj/item/ammo_box/modern/handful/riflelp)

/datum/supply_pack/rogue/bandit_arms/ammunition/mondragon_clip
	name = "Dragoon Clip, 7.62 LP (5)"
	cost = 17
	contains = list(/obj/item/ammo_box/modern/clip/mondragon)

/datum/supply_pack/rogue/bandit_arms/ammunition/leveraction_handful
	name = "Lever Action Handful, .44 (7)"
	cost = 16
	contains = list(/obj/item/ammo_box/modern/handful/leveraction)

/datum/supply_pack/rogue/bandit_arms/ammunition/rattlesnake_handful
	name = "Rattlesnake Handful, .577 (3)"
	cost = 20
	contains = list(/obj/item/ammo_box/modern/handful/rattlesnake)

/datum/supply_pack/rogue/bandit_arms/ammunition/amr
	name = "Patience Box, .50 (5)"
	cost = 45
	contains = list(/obj/item/ammo_box/modern/carton/amr)

/datum/supply_pack/rogue/bandit_arms/ammunition/lewis
	name = "Leonard Ammo Pan, .30 (97)"
	cost = 63
	contains = list(/obj/item/ammo_box/magazine/modern/lewis)

/datum/supply_pack/rogue/bandit_arms/ammunition/dp47
	name = "Redeemer Ammo Pan, 7.62 LP (48)"
	cost = 50
	contains = list(/obj/item/ammo_box/magazine/modern/dp47)

/datum/supply_pack/rogue/bandit_arms/ammunition/buckshot_handful
	name = "Buckshot Handful, 12 gauge (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot)

/datum/supply_pack/rogue/bandit_arms/ammunition/shotgun_handful
	name = "Slug Handful, 12 gauge (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/shotgun)

// ---------- Explosives

/datum/supply_pack/rogue/bandit_arms/explosive/smoke
	name = "Smoke Grenade"
	cost = 750
	contains = list(/obj/item/ww2_grenade/gas/smoke)

/datum/supply_pack/rogue/bandit_arms/explosive/molotov
	name = "Kalarian Cocktail (needs lighting)"
	cost = 750
	contains = list(/obj/item/bomb/ww2/molotov)

/datum/supply_pack/rogue/bandit_arms/explosive/frag
	name = "'Molon Labe' Hand Grenade"
	cost = 1000
	contains = list(/obj/item/ww2_grenade/frag)

/datum/supply_pack/rogue/bandit_arms/explosive/gas
	name = "'Laconic' Gas Grenade"
	cost = 1500
	contains = list(/obj/item/ww2_grenade/gas)

/datum/supply_pack/rogue/bandit_arms/explosive/dynamite
	name = "Dynamite (needs lighting)"
	cost = 600
	contains = list(/obj/item/bomb/ww2/dynamite)

/datum/supply_pack/rogue/bandit_arms/explosive/satchel
	name = "Satchel Charge (needs lighting)"
	cost = 800
	contains = list(/obj/item/bomb/ww2/satchel)

// ---------- The Pioneer's own explosives, 60% off. They sit in the Pioneer tab, and the full-price tab is hidden from Pioneers.

/datum/supply_pack/rogue/bandit_arms/pioneer
	group = "Pioneer"

/datum/supply_pack/rogue/bandit_arms/pioneer/smoke
	name = "Smoke Grenade"
	cost = 300
	contains = list(/obj/item/ww2_grenade/gas/smoke)

/datum/supply_pack/rogue/bandit_arms/pioneer/molotov
	name = "Kalarian Cocktail (needs lighting)"
	cost = 300
	contains = list(/obj/item/bomb/ww2/molotov)

/datum/supply_pack/rogue/bandit_arms/pioneer/frag
	name = "'Molon Labe' Hand Grenade"
	cost = 400
	contains = list(/obj/item/ww2_grenade/frag)

/datum/supply_pack/rogue/bandit_arms/pioneer/gas
	name = "'Laconic' Gas Grenade"
	cost = 600
	contains = list(/obj/item/ww2_grenade/gas)

/datum/supply_pack/rogue/bandit_arms/pioneer/dynamite
	name = "Dynamite (needs lighting)"
	cost = 240
	contains = list(/obj/item/bomb/ww2/dynamite)

/datum/supply_pack/rogue/bandit_arms/pioneer/satchel
	name = "Satchel Charge (needs lighting)"
	cost = 320
	contains = list(/obj/item/bomb/ww2/satchel)
