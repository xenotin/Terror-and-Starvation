// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/item/ammo_casing/modern
	name = "bullet casing"
	icon = 'modular_ww2/icons/ammo.dmi'
	icon_state = "s-casing"
	/// Played when the casing lands on a hard floor.
	var/list/fall_sound = WW2_SOUND_CASING_FALL

/obj/item/ammo_casing/modern/examine(mob/user)
	. = ..()
	if(!BB)
		. += "It's spent."
	else
		. += ww2_round_summary(projectile_type)

/obj/item/ammo_casing/modern/bounce_away(still_warm = FALSE, bounce_delay = 3)
	if(!heavy_metal)
		return
	update_icon()
	SpinAnimation(10, 1)
	var/turf/landing = get_turf(src)
	if(landing?.bullet_bounce_sound)
		addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(playsound), src, pick(fall_sound), 20, TRUE), bounce_delay)

/obj/item/ammo_casing/modern/a762
	name = "7.62mmR lead bullet casing"
	desc = "A 7.62 FMJ bullet."
	icon_state = "spent-casing_QT_rifle"
	caliber = "a762"
	projectile_type = /obj/projectile/bullet/modern/a762

/obj/item/ammo_casing/modern/a577
	name = ".577 blackout bullet piece"
	desc = "A .577 casing used for blowing heads off."
	icon_state = "spent-casing_QT_rifle"
	caliber = "a577"
	projectile_type = /obj/projectile/bullet/modern/a577

/obj/item/ammo_casing/modern/a50
	name = ".50 caliber bullet"
	desc = "An ugly bullet that breaks hearts."
	icon_state = "amrcasing-spent"
	caliber = "a50"
	projectile_type = /obj/projectile/bullet/modern/a50

/obj/item/ammo_casing/modern/a9mm
	name = "9mm bullet casing"
	desc = "A 9mm lead ball, stuffed into a bullet case."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a9mm"
	projectile_type = /obj/projectile/bullet/modern/a9mm

/obj/item/ammo_casing/modern/a44
	name = ".44 bullet casing"
	desc = "A freakishly lethal .44 bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a44"
	projectile_type = /obj/projectile/bullet/modern/a44

/obj/item/ammo_casing/modern/a22lr
	name = ".22LR bullet casing"
	desc = "A tiny .22LR bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a22lr"
	projectile_type = /obj/projectile/bullet/modern/a22lr

/obj/item/ammo_casing/modern/a45acp
	name = ".45 ACP bullet casing"
	desc = "A .45 ACP bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a45acp"
	projectile_type = /obj/projectile/bullet/modern/a45acp

/obj/item/ammo_casing/modern/a380
	name = ".380 ACP bullet casing"
	desc = "A .380 ACP bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a380"
	projectile_type = /obj/projectile/bullet/modern/a380

/obj/item/ammo_casing/modern/a45lc
	name = ".45 Long Colt bullet casing"
	desc = "A .45 Long Colt bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a45lc"
	projectile_type = /obj/projectile/bullet/modern/a45lc

/obj/item/ammo_casing/modern/a30
	name = ".30 light bullet casing"
	desc = "A .30 light bullet-piece."
	icon_state = "spent-casing_QT_pistol"
	caliber = "a30"
	projectile_type = /obj/projectile/bullet/modern/a30

/obj/item/ammo_casing/modern/a762lp
	name = "LP 7.62mm bullet casing"
	desc = "A low powder 7.62mm bullet piece."
	icon_state = "spent-casing_QT_rifle"
	caliber = "a762lp"
	projectile_type = /obj/projectile/bullet/modern/a762lp

/obj/item/ammo_casing/modern/shotgun
	name = "shotgun slug"
	desc = "An evil slug."
	icon_state = "spent-casing_QT_shotgun"
	caliber = "shotgun"
	projectile_type = /obj/projectile/bullet/modern/shotgun_slug
	fall_sound = WW2_SOUND_SHELL_FALL

/obj/item/ammo_casing/modern/shotgun/buckshot
	name = "buckshot shell"
	desc = "A plastic piece that shoots buckshot."
	icon_state = "spent-casing_shotgun"
	caliber = "shotgun"
	projectile_type = /obj/projectile/bullet/modern/pellet/shotgun_buckshot
	pellets = 6
	variance = 18
	fall_sound = WW2_SOUND_SHELL_FALL
