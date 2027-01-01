// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/item/gun/ballistic/modern/revolver/grandmaster
	name = "'Garland' Service Revolver"
	desc = "A very, very expensive revolver used by the Grandmaster. It's got a very nice finish, and looks very well made. It's also got a very high price tag, so you probably shouldn't be holding it. Chambered in .44."
	icon_state = "revolver"
	item_state = "revolver"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/revolver
	force = 10
	spread = 0
	slowdown = 0.15
	fire_sound = WW2_SOUND_REVOLVER
	dry_fire_sound = 'modular_ww2/sound/revolver_prime.ogg'
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.15
	sellprice = 33

/obj/item/gun/ballistic/modern/revolver/pace
	name = "'Pace' Prairie Revolver"
	desc = "A relatively cheap revolver, similar to the Garland. Doesn't handle as well. Not as accurate, not as well made. Still, it'll put holes in things, and that's what you need, right? Chambered in .44."
	icon_state = "pace"
	item_state = "pace"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/revolver
	force = 10
	spread = 0
	slowdown = 0.15
	fire_sound = WW2_SOUND_REVOLVER
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.30
	sellprice = 31

/obj/item/gun/ballistic/modern/revolver/webley
	name = "'Kesha' Break Open Revolver"
	desc = "A classic Kalarian revolver, known for its reliability and its intuitive break open cylinder, or at least that's what the gunsmith told you. Chambered in .44."
	icon_state = "webley"
	item_state = "webley"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/revolver
	force = 10
	spread = 0
	dry_fire_sound = 'modular_ww2/sound/revhammer.ogg'
	slowdown = 0.15
	fire_sound = 'modular_ww2/sound/webleyfire.ogg'
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.30
	sellprice = 32

/obj/item/gun/ballistic/modern/revolver/snub
	name = "'Land' Snubnose Revolver"
	desc = "A compact revolver with a short barrel. Notoriously inaccurate, but easy to conceal. Seems the kind of gun that a bandit would use, but you know, it gets the job done. Chambered in .380 ACP."
	icon_state = "snubnose"
	item_state = "snubnose"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/snubby
	force = 9
	spread = 0
	dry_fire_sound = 'modular_ww2/sound/revhammer.ogg'
	slowdown = 0.1
	fire_sound = WW2_SOUND_REVOLVER
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.30
	sellprice = 28

/obj/item/gun/ballistic/modern/revolver/doublebarrel
	name = "'Ranger' Double Barrel Shotgun"
	desc = "A cheap, double barrel shotgun. Usually made by the guy that's holding it. Chambered in 12 gauge."
	icon_state = "dshotgun"
	item_state = "dshotgun"
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/risvon
	force = 30
	spread = 0
	slowdown = 0.15
	fire_sound = WW2_SOUND_SHOTGUN
	load_sound = WW2_SOUND_SHELL_INSERT
	recoil = 0.30
	sellprice = 62
	longarm = TRUE

/obj/item/gun/ballistic/modern/revolver/sawedoff
	name = "TIZ 'Persuader' Pocket Shotgun"
	desc = "A one-shot, sawed off shotgun. This configuration's typically made by outlaws to help with deal negotiation. Chambered in 12 gauge."
	icon_state = "singlebarrel"
	item_state = "singlebarrel"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/internal/modern/shot/sawedoff
	force = 20
	throwforce = 40
	spread = 0
	slowdown = 0.15
	fire_sound = WW2_SOUND_SHOTGUN
	load_sound = WW2_SOUND_SHELL_INSERT
	recoil = 0.30
	sellprice = 59

/obj/item/gun/ballistic/modern/revolver/judge
	name = "TYK 'Judge' Revolving Rifle"
	desc = "A rifle-revolver hybrid. Typically used by national guardsmen or game hunters. Chambered in .45 Long Colt."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "revolvingrifle"
	item_state = "revolvingrifle"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BACK
	mag_type = /obj/item/ammo_box/magazine/internal/modern/judge
	force = 30
	spread = 0
	dry_fire_sound = 'modular_ww2/sound/revolver_prime.ogg'
	slowdown = 0.2
	fire_sound = WW2_SOUND_REVOLVER
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.1
	sellprice = 60
	longarm = TRUE

/obj/item/gun/ballistic/modern/revolver/mercy
	name = "LC 'Mercy' Revolver"
	desc = "A low-caliber revolver, at least it has 8 rounds in the chamber over six. Probably not gonna kill anything, unless you put it up against someone's head. Chambered in .22 LR."
	icon_state = "mercy"
	item_state = "mercy"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/mercy
	force = 10
	spread = 0
	slowdown = 0.15
	fire_sound = WW2_SOUND_REVOLVER
	load_sound = WW2_SOUND_REVOLVER_INSERT
	recoil = 0.10
	sellprice = 28
