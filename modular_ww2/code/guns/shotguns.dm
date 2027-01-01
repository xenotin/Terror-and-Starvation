// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/item/gun/ballistic/modern/action/shotgun/risvon
	name = "RTK 'Hero'"
	desc = "Paint some ugly holes into your enemies. Two shots, plus one. Glory to the Risvonian WAR MACHINE. Chambered in 12 gauge."
	icon_state = "risvshot"
	item_state = "risvshot"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/risvon
	slowdown = 0.15
	spread = 0.5
	fire_sound = WW2_SOUND_SHOTGUN
	pump_sound = 'modular_ww2/sound/shotgunpump.ogg'
	recoil = 0.15
	load_sound = WW2_SOUND_SHELL_INSERT
	sellprice = 67

/obj/item/gun/ballistic/modern/action/shotgun/eternal
	name = "PAX 'Eternal'"
	desc = "Paint some /real/ ugly holes into your enemies. Comes with a reinforced buttstock, for smashing. Chambered in 12 gauge."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "trenchgun"
	item_state = "trenchgun"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/eternal
	slowdown = 0.15
	spread = 0.5
	fire_sound = WW2_SOUND_SHOTGUN
	pump_sound = 'modular_ww2/sound/shotgunpump.ogg'
	recoil = 0.15
	load_sound = WW2_SOUND_SHELL_INSERT
	force = 75
	sellprice = 73
	possible_item_intents = list(/datum/intent/shoot/modern/shotgun, /datum/intent/mace/smash, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/action/shotgun/levershotgun
	name = "MNZ 'Hare'"
	desc = "A lever action shotgun! These have recently acquired some fame after being adopted by the Voltigeurs. Chambered in 12 gauge."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "levershotgun"
	item_state = "levershotgun"
	w_class = WEIGHT_CLASS_BULKY
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/levershotgun
	slowdown = 0.15
	spread = 0.5
	fire_sound = WW2_SOUND_SHOTGUN
	pump_sound = 'modular_ww2/sound/leveractioncock.ogg'
	recoil = 0.15
	load_sound = WW2_SOUND_SHELL_INSERT
	sellprice = 70

/obj/item/gun/ballistic/modern/action/shotgun/auto8
	name = "AO-8 'Willbreaker'"
	desc = "Death comes slowly, then all at once. Chambered in 12 gauge."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "auto8"
	item_state = "auto8"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/auto8
	slowdown = 0.15
	spread = 0.5
	fire_sound = WW2_SOUND_AUTOSHOTGUN
	pump_sound = 'modular_ww2/sound/patiencecock.ogg'
	recoil = 0.15
	load_sound = WW2_SOUND_SHELL_INSERT
	semi_auto = TRUE
	sellprice = 80
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/action/shotgun/auto5
	name = "AO-5 'Gloria'"
	desc = "A sawed-off AO-8 with a smaller tube. Strangely, these can be found in the WAR MACHINE already sawed off- but only very rarely. Chambered in 12 gauge."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "auto5"
	item_state = "auto5"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/auto5
	slowdown = 0.15
	spread = 0.5
	fire_sound = WW2_SOUND_AUTOSHOTGUN
	pump_sound = 'modular_ww2/sound/patiencecock.ogg'
	recoil = 0.15
	load_sound = WW2_SOUND_SHELL_INSERT
	semi_auto = TRUE
	sellprice = 77
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, INTENT_GENERIC)
