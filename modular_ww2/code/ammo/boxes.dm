// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/// Shared by every loose ammo container. Ratwood's base update_icon() blanks the description, so restore it.
/obj/item/ammo_box/modern
	name = "ammunition"
	desc = ""
	icon = 'modular_ww2/icons/ammo.dmi'
	multiple_sprites = AMMO_BOX_PER_BULLET

/obj/item/ammo_box/modern/update_icon()
	. = ..()
	desc = initial(desc)

/obj/item/ammo_box/modern/examine(mob/user)
	. = ..()
	. += length(stored_ammo) ? "It holds [length(stored_ammo)] round\s." : "It's empty."
	var/obj/item/ammo_casing/casing = ammo_type
	. += ww2_round_summary(initial(casing.projectile_type))

/// Loose rounds held together in the hand. Vanishes once the last one is taken.
/obj/item/ammo_box/modern/handful
	multiload = FALSE

/obj/item/ammo_box/modern/handful/update_icon()
	if(QDELETED(src))
		return
	if(!length(stored_ammo))
		qdel(src)
		return
	return ..()

/obj/item/ammo_box/magazine/modern
	name = "magazine"
	icon = 'modular_ww2/icons/ammo.dmi'
	multiple_sprites = AMMO_BOX_PER_BULLET

/obj/item/ammo_box/magazine/modern/update_icon()
	. = ..()
	desc = initial(desc)

/obj/item/ammo_box/magazine/modern/examine(mob/user)
	. = ..()
	. += length(stored_ammo) ? "It holds [length(stored_ammo)] round\s." : "It's empty."
	var/obj/item/ammo_casing/casing = ammo_type
	. += ww2_round_summary(initial(casing.projectile_type))

/obj/item/ammo_box/modern/carton/amr
	name = "box of destroyer rounds"
	desc = "A box of .50 cal super-bullets. Five rounds, per box."
	icon_state = "antitank-ammobox"
	ammo_type = /obj/item/ammo_casing/modern/a50
	caliber = "a50"
	max_ammo = 5
	multiload = 0

/obj/item/ammo_box/modern/clip/pistol
	name = "pistol ammo clip"
	desc = "A cheap and simple device meant to pair with the 'Harland' pistol line."
	icon_state = "pistol_clip"
	ammo_type = /obj/item/ammo_casing/modern/a9mm
	caliber = "a9mm"
	max_ammo = 7

/obj/item/ammo_box/modern/clip/reaper
	name = "reaper clip"
	desc = "A metal piece used for filling up the REAPER."
	icon_state = "rsc"
	ammo_type = /obj/item/ammo_casing/modern/a762
	caliber = "a762"
	max_ammo = 5

/obj/item/ammo_box/modern/clip/broomhandle
	name = "rifle ammo clip"
	desc = "A metal piece used for filling up the broomhandle pistol or other rifles."
	icon_state = "LQ-clip"
	ammo_type = /obj/item/ammo_casing/modern/a762
	caliber = "a762"
	max_ammo = 5

/obj/item/ammo_box/modern/clip/mondragon
	name = "Low Powder Rifle clip"
	desc = "A metal piece used for filling up a rifle with a lower powder load."
	icon_state = "LP-clip"
	ammo_type = /obj/item/ammo_casing/modern/a762lp
	caliber = "a762lp"
	max_ammo = 5

/obj/item/ammo_box/modern/handful/rifle
	name = "handful of rifle bullets"
	desc = "A handful of rifle bullets."
	icon_state = "rifle-handful_QT"
	ammo_type = /obj/item/ammo_casing/modern/a762
	caliber = "a762"
	max_ammo = 5
	multiload = 0

/obj/item/ammo_box/modern/handful/riflelp
	name = "handful of 7.62LP bullets"
	desc = "A handful of low powder rifle bullets."
	icon_state = "LP-rifle-handful"
	ammo_type = /obj/item/ammo_casing/modern/a762lp
	caliber = "a762lp"
	max_ammo = 5
	multiload = 0

/obj/item/ammo_box/modern/handful/leveraction
	name = "handful of custom bullets"
	desc = "A handful of high-powered pistol bullets."
	icon_state = "pistol-handful"
	ammo_type = /obj/item/ammo_casing/modern/a44
	caliber = "a44"
	max_ammo = 7
	multiload = 0

/obj/item/ammo_box/modern/handful/mercy
	name = "handful of tiny bullets"
	desc = "A handful of small, low caliber pistol bullets."
	icon_state = "pistol-handful"
	ammo_type = /obj/item/ammo_casing/modern/a22lr
	caliber = "a22lr"
	max_ammo = 7
	multiload = 0

/obj/item/ammo_box/modern/handful/judge
	name = "handful of heavy revolver bullets"
	desc = "A handful of heavy revolver bullets."
	icon_state = "revolverhandful"
	ammo_type = /obj/item/ammo_casing/modern/a45lc
	caliber = "a45lc"
	max_ammo = 6
	multiload = 0

/obj/item/ammo_box/modern/handful/rattlesnake
	name = "handful of blackout bullets"
	desc = "A handful of machine-produced blackout bullets."
	icon_state = "riflehandful"
	ammo_type = /obj/item/ammo_casing/modern/a577
	caliber = "a577"
	max_ammo = 3
	multiload = 0

/obj/item/ammo_box/modern/handful/shotgun
	name = "handful of shotgun slugs"
	desc = "A handful of yummy slugs."
	icon_state = "shotgun-handful_QT"
	ammo_type = /obj/item/ammo_casing/modern/shotgun
	caliber = "shotgun"
	max_ammo = 5
	multiload = 0

/obj/item/ammo_box/modern/handful/shotgun/buckshot
	name = "handful of buckshot"
	desc = "A handful of evil buckshot."
	icon_state = "shotgun-handful"
	ammo_type = /obj/item/ammo_casing/modern/shotgun/buckshot
	caliber = "shotgun"
	max_ammo = 5
	multiload = 0

/obj/item/ammo_box/magazine/modern/jackal
	name = "jackal magazine"
	desc = "An extractable magazine. It has a spring on the bottom, and can be seen through."
	icon_state = "handgunmag"
	ammo_type = /obj/item/ammo_casing/modern/a22lr
	caliber = "a22lr"
	max_ammo = 7
	multiload = 1
	sellprice = 3

/obj/item/ammo_box/magazine/modern/fury
	name = "fury magazine"
	desc = "An extractable magazine. It has a few holes punched in it, you can see the rounds through it."
	icon_state = "coltmag"
	ammo_type = /obj/item/ammo_casing/modern/a45acp
	caliber = "a45acp"
	max_ammo = 7
	multiload = 1
	sellprice = 5

/obj/item/ammo_box/magazine/modern/luger
	name = "KRL magazine"
	desc = "An extractable magazine. It looks like a standard pistol magazine, except a bit bigger."
	icon_state = "lugermag"
	ammo_type = /obj/item/ammo_casing/modern/a9mm
	caliber = "a9mm"
	max_ammo = 9
	multiload = 1
	sellprice = 4

/obj/item/ammo_box/magazine/modern/cfmag
	name = "Certain Fury magazine"
	desc = "An extractable magazine. It looks like a Fury magazine, but MUCH bigger."
	icon_state = "cfmag"
	ammo_type = /obj/item/ammo_casing/modern/a45acp
	caliber = "a45acp"
	max_ammo = 15
	multiload = 1
	sellprice = 8

/obj/item/ammo_box/magazine/modern/lewis
	name = "Leonard ammo pan"
	desc = "A pan magazine for the Lewis gun."
	icon_state = "lewismag"
	caliber = "a30"
	max_ammo = 97
	multiload = 1
	ammo_type = /obj/item/ammo_casing/modern/a30
	grid_width = 64
	grid_height = 64
	sellprice = 20
	multiple_sprites = AMMO_BOX_FULL_EMPTY

/obj/item/ammo_box/magazine/modern/dp47
	name = "Redeemer ammo pan"
	desc = "A pan magazine for the DP47."
	icon_state = "dp47mag"
	ammo_type = /obj/item/ammo_casing/modern/a762lp
	caliber = "a762lp"
	max_ammo = 48
	multiload = 1
	grid_width = 32
	grid_height = 64
	sellprice = 16
	multiple_sprites = AMMO_BOX_FULL_EMPTY

/obj/item/ammo_box/modern/speedloader/magnum
	name = "speed loader"
	desc = "A nice little device that allows for swift reloading."
	icon_state = "magnum"
	ammo_type = /obj/item/ammo_casing/modern/a44
	caliber = "a44"
	max_ammo = 6

/obj/item/ammo_box/modern/speedloader/snub
	name = "small speed loader"
	desc = "A nice little device that allows for swift reloading, but for smaller bullets."
	icon_state = "magnum"
	ammo_type = /obj/item/ammo_casing/modern/a380
	caliber = "a380"
	max_ammo = 6
