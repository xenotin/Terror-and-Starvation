// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/item/gun/ballistic/modern/action/pistol/jackal
	name = "SPR 'Jackal'"
	desc = "One of the few semi-automatic designs that's ever been produced. Comes with its own magazine, and fires a weak cartridge. Chambered in .22 LR."
	icon_state = "handgun"
	item_state = "handgun"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/modern/jackal
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 43
	longarm = FALSE
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/commandant
	name = "ANL 'Liberation'"
	desc = "Clip-loaded, fully automatic pistol. Honor the Divegat. Chambered in 9mm."
	icon_state = "machinepistol"
	item_state = "machinepistol"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BACK
	mag_type = /obj/item/ammo_box/magazine/internal/modern/machinepistol
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/hpistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/clipload.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 310

/obj/item/gun/ballistic/modern/action/pistol/fury
	name = "XOZ 'Fury'"
	desc = "A rather rare semi-auto pistol. Chambered in .45 ACP."
	icon_state = "colt"
	item_state = "colt"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/modern/fury
	slowdown = 0.15
	spread = 0.5
	force = 25
	pump_sound = 'modular_ww2/sound/hpistol_cock.ogg'
	fire_sound = WW2_SOUND_COLT
	load_sound = 'modular_ww2/sound/coltmagin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 46
	longarm = FALSE
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/broomhandle
	name = "KR 'Trenchsweeper'"
	desc = "Heavy and uncomfortable, requiring two hands to fire. Engraved with a golden 'KR'. Chambered in 7.62mmR."
	icon_state = "broomhandle"
	item_state = "luger"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_BACK
	mag_type = /obj/item/ammo_box/magazine/internal/modern/broomhandle
	slowdown = 0.25
	spread = 0.5
	force = 25
	pump_sound = 'modular_ww2/sound/hpistol_cock.ogg'
	fire_sound = WW2_SOUND_RIFLE
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.2
	semi_auto = TRUE
	sellprice = 48

/obj/item/gun/ballistic/modern/action/pistol/luger
	name = "KR 'Confessor'"
	desc = "You know, they say that these guns are unique to King's Row - coming from an Outlet that hasn't been discovered by either of the two Nations. Chambered in 9mm."
	icon_state = "officerluger"
	item_state = "officerluger"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/modern/luger
	slowdown = 0.15
	spread = 0.5
	force = 15
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 45
	longarm = FALSE
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/offiseroluger
	name = "ZOM 'Galinha'"
	desc = "Straight from the Machine. Chambered in 9mm."
	icon_state = "luger"
	item_state = "luger"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/modern/luger
	slowdown = 0.15
	spread = 0.5
	force = 15
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 45
	longarm = FALSE
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/artyluger
	name = "KR 'Preacher'"
	desc = "In-house modification of a Confessor, rather expensive. Chambered in 9mm."
	icon_state = "artyluger"
	item_state = "artyluger"
	w_class = WEIGHT_CLASS_SMALL
	mag_type = /obj/item/ammo_box/magazine/modern/luger
	slowdown = 0.2
	spread = 0.5
	force = 30
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.05
	semi_auto = TRUE
	sellprice = 48
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/infiltrator
	name = "KR 'Infiltrator'"
	desc = "A 20-round, semi-automatic pistol. It goes all in on the ammo capacity - meaning that the caliber's pretty weak, and it can't be reloaded. Chambered in .30."
	icon_state = "mauser"
	item_state = "mauser"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/internal/modern/infiltrator
	slowdown = 0.15
	spread = 0.5
	force = 15
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_CARBINE
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 42
	longarm = FALSE

/obj/item/gun/ballistic/modern/action/pistol/mpcolt
	name = "MP 'Certain Fury'"
	desc = "In-fort modification of a Fury, fitted with a stock made from some other rifle, a grip, and with a flared magwell, allowing it to fit in bigger magazines. Chambered in .45 ACP."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "mp1911"
	item_state = "mp1911"
	w_class = WEIGHT_CLASS_NORMAL
	mag_type = /obj/item/ammo_box/magazine/modern/cfmag
	slowdown = 0.2
	spread = 0.5
	force = 30
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_COLT
	load_sound = 'modular_ww2/sound/coltmagin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.05
	semi_auto = TRUE
	sellprice = 300
	internal_magazine = FALSE

/obj/item/gun/ballistic/modern/action/pistol/risvocarb
	name = "KAR 'Marland' Pistol Carbine"
	desc = "A modified Harland pistol fitted with a cheap stock, and with a much more expensive internal magazine. Chambered in 9mm."
	icon = 'modular_ww2/icons/guns_64.dmi'
	icon_state = "m1912"
	item_state = "m1912"
	w_class = WEIGHT_CLASS_NORMAL
	mag_type = /obj/item/ammo_box/magazine/internal/modern/risvocarb
	slowdown = 0.2
	spread = 0.5
	force = 30
	pump_sound = 'modular_ww2/sound/pistol_cock.ogg'
	fire_sound = WW2_SOUND_CARBINE
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	eject_sound = 'modular_ww2/sound/pistol_magout.ogg'
	recoil = 0.05
	semi_auto = TRUE
	sellprice = 305

/obj/item/gun/ballistic/modern/action/pistol/harland
	name = "SiR 'Harland'"
	desc = "A clip-loaded pistol. Mass produced, and issued to Risvon Soldats. Chambered in 9mm."
	icon_state = "pocketpistol"
	item_state = "handgun"
	w_class = WEIGHT_CLASS_SMALL
	slot_flags = ITEM_SLOT_HIP
	mag_type = /obj/item/ammo_box/magazine/internal/modern/pistol
	slowdown = 0.15
	spread = 0.5
	pump_sound = 'modular_ww2/sound/hpistol_cock.ogg'
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/clipload.ogg'
	recoil = 0.15
	semi_auto = TRUE
	sellprice = 43
	longarm = FALSE
