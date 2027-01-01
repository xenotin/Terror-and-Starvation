// What the GOLDFACE charges for firearms. Every gun has its own price, in tiers that do not overlap.
// /datum/supply_pack rolls each price up to 10% up or down at the start of every round, like the rest of the merchant's stock.
// The range by each heading is what that roll can give. The shops then add their own markup, see tax_stamp.dm.
// Guns resell for a third of the price here, and that is rolled per gun too: see sellprice in code/guns.

/datum/supply_pack/rogue/ww2_firearms
	group = "Firearms"
	crate_name = "merchant guild's crate"
	crate_type = /obj/structure/closet/crate/chest/merchant
	not_in_public = TRUE

/// Submachine guns and light machine guns. They only roll 5% either way, or the dearest of one could pass the cheapest of the other.
/datum/supply_pack/rogue/ww2_firearms/automatic/New()
	. = ..()
#ifndef TESTSERVER
	var/swing = round(initial(cost) * 0.05)
	cost = rand(initial(cost) - swing, initial(cost) + swing)
#endif

// ---------- Revolvers: 77 to 110

/datum/supply_pack/rogue/ww2_firearms/mercy
	name = "LC 'Mercy' Revolver"
	cost = 85
	contains = list(/obj/item/gun/ballistic/modern/revolver/mercy)

/datum/supply_pack/rogue/ww2_firearms/snub
	name = "'Land' Snubnose Revolver"
	cost = 85
	contains = list(/obj/item/gun/ballistic/modern/revolver/snub)

/datum/supply_pack/rogue/ww2_firearms/pace
	name = "'Pace' Prairie Revolver"
	cost = 92
	contains = list(/obj/item/gun/ballistic/modern/revolver/pace)

/datum/supply_pack/rogue/ww2_firearms/webley
	name = "'Kesha' Break Open Revolver"
	cost = 96
	contains = list(/obj/item/gun/ballistic/modern/revolver/webley)

/datum/supply_pack/rogue/ww2_firearms/grandmaster
	name = "'Garland' Service Revolver"
	cost = 100
	contains = list(/obj/item/gun/ballistic/modern/revolver/grandmaster)

// ---------- Pistols: 113 to 159

/datum/supply_pack/rogue/ww2_firearms/infiltrator
	name = "KR 'Infiltrator' One-Use Pistol"
	cost = 125
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/infiltrator)

/datum/supply_pack/rogue/ww2_firearms/harland
	name = "SiR 'Harland' Pistol"
	cost = 130
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/harland)

/datum/supply_pack/rogue/ww2_firearms/jackal
	name = "SPR 'Jackal' Pistol"
	cost = 130
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/jackal)

/datum/supply_pack/rogue/ww2_firearms/offiseroluger
	name = "ZOM 'Galinha' Pistol"
	cost = 134
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/offiseroluger)

/datum/supply_pack/rogue/ww2_firearms/luger
	name = "KR 'Confessor' Pistol"
	cost = 136
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/luger)

/datum/supply_pack/rogue/ww2_firearms/fury
	name = "XOZ 'Fury' Pistol"
	cost = 138
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/fury)

/datum/supply_pack/rogue/ww2_firearms/broomhandle
	name = "KR 'Trenchsweeper' Heavy Pistol"
	cost = 145
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/broomhandle)

/datum/supply_pack/rogue/ww2_firearms/artyluger
	name = "KR 'Preacher' Stocked Pistol"
	cost = 145
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/artyluger)

// ---------- Rifles: 161 to 264

/datum/supply_pack/rogue/ww2_firearms/leverleg
	name = "'Mare' Baye VII Sawn-off Lever Action"
	cost = 178
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/leverleg)

/datum/supply_pack/rogue/ww2_firearms/perserdun
	name = "SKT 'Order' Bolt Action Rifle"
	cost = 180
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/perserdun)

/datum/supply_pack/rogue/ww2_firearms/springfield
	name = "MFG 'Springer' Bolt Action Rifle"
	cost = 180
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/springfield)

/datum/supply_pack/rogue/ww2_firearms/judge
	name = "TYK 'Judge' Revolving Rifle"
	cost = 180
	contains = list(/obj/item/gun/ballistic/modern/revolver/judge)

/datum/supply_pack/rogue/ww2_firearms/lebel
	name = "SOG 'Regal' Bolt Action Rifle"
	cost = 190
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/lebel)

/datum/supply_pack/rogue/ww2_firearms/enfield
	name = "FKZ 'Flicker' Bolt Action Rifle"
	cost = 195
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/enfield)

/datum/supply_pack/rogue/ww2_firearms/leveraction
	name = "'Ark' Kaye XLVII Lever Action Rifle"
	cost = 205
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/leveraction)

/datum/supply_pack/rogue/ww2_firearms/rattlesnake
	name = "BRH 'Rattlesnake' Breech Rifle"
	cost = 215
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/rattlesnake)

/datum/supply_pack/rogue/ww2_firearms/mondragon
	name = "YKA 'Dragoon' Suppressed Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/mondragon)

/datum/supply_pack/rogue/ww2_firearms/reaper
	name = "GRD 'Reaper' Semi-Automatic Rifle"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/reaper)

// ---------- Shotguns, level with rifles: 161 to 264

/datum/supply_pack/rogue/ww2_firearms/sawedoff
	name = "TIZ 'Persuader' Pocket Shotgun"
	cost = 178
	contains = list(/obj/item/gun/ballistic/modern/revolver/sawedoff)

/datum/supply_pack/rogue/ww2_firearms/doublebarrel
	name = "'Ranger' Double Barrel Shotgun"
	cost = 185
	contains = list(/obj/item/gun/ballistic/modern/revolver/doublebarrel)

/datum/supply_pack/rogue/ww2_firearms/risvon
	name = "RTK 'Hero' Shotgun"
	cost = 200
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/risvon)

/datum/supply_pack/rogue/ww2_firearms/levershotgun
	name = "MNZ 'Hare' Lever Action Shotgun"
	cost = 210
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/levershotgun)

/datum/supply_pack/rogue/ww2_firearms/eternal
	name = "PAX 'Eternal' Shotgun"
	cost = 220
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/eternal)

/datum/supply_pack/rogue/ww2_firearms/auto5
	name = "AO-5 'Gloria' Shotgun"
	cost = 230
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/auto5)

/datum/supply_pack/rogue/ww2_firearms/auto8
	name = "AO-8 'Willbreaker' Shotgun"
	cost = 240
	contains = list(/obj/item/gun/ballistic/modern/action/shotgun/auto8)

// ---------- Submachine guns and pistol-caliber carbines: 855 to 976

/datum/supply_pack/rogue/ww2_firearms/automatic/mpcolt
	name = "MP 'Certain Fury' Carbine"
	cost = 900
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/mpcolt)

/datum/supply_pack/rogue/ww2_firearms/automatic/risvocarb
	name = "KAR 'Marland' Carbine"
	cost = 915
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/risvocarb)

/datum/supply_pack/rogue/ww2_firearms/automatic/commandant
	name = "ANL 'Liberation' Machine Pistol"
	cost = 930
	contains = list(/obj/item/gun/ballistic/modern/action/pistol/commandant)

// ---------- Anti-materiel rifle: 360 to 440

/datum/supply_pack/rogue/ww2_firearms/patience
	name = "AMR 'Patience' Anti-Materiel Rifle"
	cost = 400
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/patience)

// ---------- Light machine guns: 1036 to 1176

/datum/supply_pack/rogue/ww2_firearms/automatic/dp47
	name = "RSV 'Redeemer' Light Machine Gun"
	cost = 1090
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/dp47)

/datum/supply_pack/rogue/ww2_firearms/automatic/lewis
	name = "KR 'Leonard' Light Machine Gun"
	cost = 1120
	contains = list(/obj/item/gun/ballistic/modern/action/rifle/lewis)
