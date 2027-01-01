// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/item/gun/ballistic/modern/action/rifle/perserdun
	name = "SKT 'Order'"
	desc = "A piece of shit reproduction rifle, trying to replicate those spat out by the WAR MACHINE. Made by Perserdunian forces and chambered in 7.62mmR."
	icon_state = "karabiner"
	item_state = "karabiner"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/perserdun
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = WW2_SOUND_RIFLE
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	sellprice = 60

/obj/item/gun/ballistic/modern/action/rifle/leveraction
	name = "'Ark' Kaye XLVII"
	desc = "A genuine lever action, produced by a WAR MACHINE's outlet. Chambered in .44."
	icon_state = "leverchester"
	item_state = "leverchester"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/leverchester
	slowdown = 0.15
	spread = 0.5
	slamfire = TRUE
	pump_sound = 'modular_ww2/sound/leveractioncock.ogg'
	fire_sound = WW2_SOUND_LEVER
	load_sound = 'modular_ww2/sound/leveractioninsert.ogg'
	recoil = 0.15
	sellprice = 68

/obj/item/gun/ballistic/modern/action/rifle/leverleg
	name = "'Mare' Baye VII"
	desc = "A genuine lever action, produced by a WAR MACHINE's outlet, cut down. Chambered in .44."
	icon_state = "sawn-leverchester"
	item_state = "sawn-leverchester"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/leverleg
	slowdown = 0.05
	spread = 0.5
	slamfire = TRUE
	pump_sound = 'modular_ww2/sound/leveractioncock.ogg'
	fire_sound = WW2_SOUND_LEVER
	load_sound = 'modular_ww2/sound/leveractioninsert.ogg'
	recoil = 0.15
	sellprice = 59

/obj/item/gun/ballistic/modern/action/rifle/rattlesnake
	name = "BRH 'Rattlesnake'"
	desc = "A one-shot, breech-loaded rifle. Comes with a cloth, tucked in the RIGHT SIDE of the stock. Chambered in .577 Blackout."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "rattlesnake"
	item_state = "rattlesnake"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/rattlesnake
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/bolt-work.ogg'
	fire_sound = WW2_SOUND_RATTLESNAKE
	load_sound = 'modular_ww2/sound/rattleload.ogg'
	recoil = 2
	sellprice = 72
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, /datum/intent/stab/militia, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/action/rifle/mondragon
	name = "YKA 'Dragoon'"
	desc = "A weak, semi-automatic rifle. High capacity, low powder - comes suppressed. Chambered in LP 7.62mm."
	icon = 'modular_ww2/icons/guns_48.dmi'
	icon_state = "dragoon"
	item_state = "dragoon"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/mondragon
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = 'modular_ww2/sound/suppressed_fire.ogg'
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 80

/obj/item/gun/ballistic/modern/action/rifle/springfield
	name = "MFG 'Springer'"
	desc = "A straight-bolt action rifle. Posed to replace the Harland, eventually. Chambered in 7.62mmR."
	icon_state = "springfield"
	item_state = "springfield"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/perserdun
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = WW2_SOUND_RIFLE
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	sellprice = 60

/obj/item/gun/ballistic/modern/action/rifle/enfield
	name = "FKZ 'Flicker'"
	desc = "Something similar to the Dragoon - though this one comes unsuppressed. Chambered in LP 7.62mm."
	icon_state = "enfield"
	item_state = "enfield"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/mondragon
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = 'modular_ww2/sound/enfieldfire.ogg'
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	sellprice = 65

/obj/item/gun/ballistic/modern/action/rifle/lebel
	name = "SOG 'Regal'"
	desc = "A Kalarian bolt action rifle, Hold more rounds in the internal magazine, but it's still an utter pain to load. Chambered in 7.62mmR."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "lebeler"
	item_state = "lebeler"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/lebel
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = 'modular_ww2/sound/enfieldfire.ogg'
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.25
	sellprice = 63

/obj/item/gun/ballistic/modern/action/rifle/lewis
	name = "KR 'Leonard'"
	desc = "One of the only light machine guns produced by the WAR MACHINE. Chambered in .30. This one sports a gun shield at the front, won't block any rounds coming your way, but it'll still be good enough to stop an axe or a shortsword. There is a tally mark for each man who's held it before you. It's at XII."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "lewisgun"
	item_state = "lewisgun"
	item_flags = SLOWS_WHILE_IN_HAND
	mag_type = /obj/item/ammo_box/magazine/modern/lewis
	slowdown = 2
	force = 40
	spread = 3
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = WW2_SOUND_LEWIS
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	semi_auto = TRUE
	wdefense = 2
	max_integrity = 150
	sellprice = 373
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, /datum/intent/mace/smash/shield, INTENT_GENERIC)
	internal_magazine = FALSE
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'

/obj/item/gun/ballistic/modern/action/rifle/dp47
	name = "RSV 'Redeemer'"
	desc = "A light machine gun, produced by the WAR MACHINE. Fires rifle rounds at a high rate of fire, with a dinner plate on top of it. It's one of a kind. Chambered in 7.62 LP."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "dp47"
	item_state = "dp47"
	item_flags = SLOWS_WHILE_IN_HAND
	mag_type = /obj/item/ammo_box/magazine/modern/dp47
	slowdown = 0.7
	force = 40
	spread = 2
	pump_sound = 'modular_ww2/sound/riflecock.ogg'
	fire_sound = WW2_SOUND_DP47
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 363
	internal_magazine = FALSE
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'

/obj/item/gun/ballistic/modern/action/rifle/patience
	name = "AMR 'Patience'"
	desc = "The Empire loves weapons like these. Shreds through people, and kicks like a bitch. Chambered in .50."
	icon_state = "heavysniper"
	item_state = "heavysniper"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/patience
	slowdown = 0.5
	spread = 0.2
	pump_sound = 'modular_ww2/sound/patiencecock.ogg'
	fire_sound = list('modular_ww2/sound/sniper_fire.ogg')
	load_sound = 'modular_ww2/sound/patienceload.ogg'
	dist_fire_sound = WW2_SOUND_DISTANT_HEAVY
	far_volume = 60
	recoil = 4
	sellprice = 133

/obj/item/gun/ballistic/modern/action/rifle/reaper
	name = "GRD 'Reaper'"
	desc = "One of the few semi-automatic guns around- and a treasure for anyone who can get their hands on one. You can load it with special clips, or by hand. Chambered in 7.62mmR."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "rsc"
	item_state = "rsc"
	mag_type = /obj/item/ammo_box/magazine/internal/modern/reaper
	slowdown = 0.2
	fire_sound = WW2_SOUND_RIFLE
	pump_sound = 'modular_ww2/sound/smg_cock.ogg'
	load_sound = 'modular_ww2/sound/smg_magin.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 80

/// The cloth tucked into the stock: use the gun on itself with right click to wipe it down.
/obj/item/gun/ballistic/modern/action/rifle/rattlesnake/rmb_self(mob/user)
	user.changeNext_move(CLICK_CD_MELEE)
	if(isliving(user))
		clean_gun(user)
