// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/obj/projectile/bullet/modern
	name = "bullet"
	icon = 'modular_ww2/icons/is12_bullet.dmi'
	icon_state = "bullet"
	hitscan = FALSE // set to TRUE for instant hits with a tracer line, but then nobody gets suppressed
	range = 20
	speed = WW2_BULLET_SPEED
	light_color = "#e38f46"
	light_outer_range = 2
	woundclass = BCLASS_PIERCE
	npc_simple_damage_mult = WW2_NPC_DAMAGE_MULT
	pen_integrity_factor = 1
	/// Share of the remaining damage that padding under the armor takes off. Set while the armor is checked.
	var/struck_softening = 0
	/// Armor penetration: subtracted from the ballistic rating of worn armor. On a 0-100 scale, unlike armor_penetration.
	var/piercing = 0
	/// Multiplies the integrity damage done to armor that this bullet strikes.
	var/armor_wear_mult = 1
	/// Full-power rifle round or bigger: wears down armor that is built to outlast lighter bullets, see ballistic_wear_mult.
	var/full_power = FALSE
	/// Bigger than .45 ACP: bursts the skull of a helpless victim at point-blank range.
	var/skull_burster = FALSE
	/// Short name shown to players when comparing rounds with armor.
	var/caliber_name
	/// Ballistic rating of the armor this bullet is striking, if any.
	var/struck_rating = 0
	/// The bullet just rang off steel or better, so a stopped one makes no flesh sound.
	var/struck_steel = FALSE
	/// The bullet hit a ward that lets no bullet through, see stops_all_bullets.
	var/struck_ward = FALSE
	muzzle_type = null // the gun draws the flash, see code/guns/gun_effects.dm
	tracer_type = /obj/effect/projectile/tracer/ww2_bullet

/// Ignores armor, shields, parries, guards and reflection. Solid walls and wards that mages cast on themselves still stop it.
/obj/projectile
	var/unstoppable = FALSE

/// How much damage armor with the given ballistic rating takes off this bullet. Called by run_armor_check().
/obj/projectile/bullet/modern/proc/get_blocked_damage(rating)
	struck_rating = rating
	var/softening = struck_softening
	struck_softening = 0
	if(struck_ward) // the only thing that stops a .50
		return damage * 10
	if(unstoppable)
		return 0
	. = max(0, rating - piercing)
	if(softening && . < damage) // it got through, into the padding underneath
		. += (damage - .) * softening

/// Integrity damage done to armor of this rating. Armor that badly outclasses the bullet is not even scratched.
/obj/projectile/bullet/modern/proc/get_armor_wear(rating)
	return is_outclassed_by(rating) ? 0 : (damage * armor_wear_mult)

/obj/projectile/bullet/modern/proc/is_outclassed_by(rating)
	return (rating - piercing) >= (initial(damage) * WW2_OUTCLASSED_MULT)

/obj/projectile/bullet/modern/on_hit(atom/target, blocked = FALSE, shielded_zone)
	// Read these first: the parent multiplies damage against mindless creatures.
	var/base_damage = damage
	var/penetrating_damage = damage - blocked
	var/armor_rating = struck_rating
	var/rang_steel = struck_steel
	var/warded = struck_ward
	struck_rating = 0
	struck_steel = FALSE
	struck_ward = FALSE
	if(isliving(target))
		train_shooter(target)
	. = ..()
	if(!shielded_zone && isliving(target) && !warded && (penetrating_damage > 0 || !rang_steel))
		play_hit_sound(target, WW2_SOUND_FLESH_HIT, 60, "ww2_flesh_hit")
	if(!shielded_zone && isliving(target) && !warded && penetrating_damage <= 0)
		inflict_blunt_trauma(target, base_damage)
	if(shielded_zone || !ishuman(target)) // a zone is only passed when a shield caught the bullet
		return
	var/mob/living/carbon/human/victim = target
	if(victim.status_flags & GODMODE)
		return
	if(penetrating_damage > 0 && is_execution(victim))
		burst_skull(victim)
	if(victim.stat == DEAD)
		return
	victim.suppress(WW2_SUPPRESSION_PER_HIT, TRUE)
	if(warded)
		if(!istype(src, /obj/projectile/bullet/modern/pellet)) // one line per shot, not per pellet
			to_chat(victim, span_notice("[victim.get_bulletproof_cover(def_zone)] stops the [caliber_name] round."))
		return
	if(penetrating_damage <= 0)
		stopped_by_armor(victim, base_damage, armor_rating)
	else if(firer != victim || lethal_in_mouth) // a weak round in the mouth has its own roll, see mouth_shot.dm
		inflict_gunshot(victim, penetrating_damage)

/// Plays one hit sound per victim at a time, so a load of buckshot is not six times as loud.
/obj/projectile/bullet/modern/proc/play_hit_sound(mob/living/victim, list/sounds, volume, timer_key)
	if(victim.mob_timers[timer_key] && world.time < victim.mob_timers[timer_key] + 1)
		return
	victim.mob_timers[timer_key] = world.time
	playsound(victim, pick(sounds), volume, TRUE)

/// Shot loses damage with every tile travelled.
/obj/projectile/bullet/modern/pellet
	name = "pellet"
	icon = 'modular_ww2/icons/pellet.dmi'
	icon_state = "pellet"
	light_outer_range = 0
	var/tile_dropoff = 0.9

/obj/projectile/bullet/modern/pellet/Range()
	. = ..()
	if(QDELETED(src))
		return
	damage -= tile_dropoff
	if(damage <= 0)
		qdel(src)

/obj/effect/projectile/tracer/ww2_bullet
	icon = 'modular_ww2/icons/tracer.dmi'
	icon_state = "bullet"

/obj/projectile/bullet/modern/a762
	name = "7.62mmR lead bullet"
	damage = 90
	armor_penetration = WW2_PEN_A762
	caliber_name = "7.62mmR"
	piercing = 35 * WW2_PIERCING_MULT
	full_power = TRUE
	skull_burster = TRUE

/obj/projectile/bullet/modern/a577
	name = ".577 bullet"
	damage = 140
	armor_penetration = WW2_PEN_A577
	caliber_name = ".577"
	piercing = 30 * WW2_PIERCING_MULT
	armor_wear_mult = 1.5
	full_power = TRUE
	skull_burster = TRUE

/obj/projectile/bullet/modern/a50
	name = ".50 caliber bullet"
	damage = 150
	armor_penetration = WW2_PEN_A50
	caliber_name = ".50"
	piercing = 100
	armor_wear_mult = 3
	unstoppable = TRUE
	full_power = TRUE
	skull_burster = TRUE

/obj/projectile/bullet/modern/a9mm
	name = "9mm bullet"
	damage = 45
	armor_penetration = WW2_PEN_A9MM
	caliber_name = "9mm"
	piercing = 10 * WW2_PIERCING_MULT

/obj/projectile/bullet/modern/a44
	name = ".44 bullet"
	damage = 65
	armor_penetration = WW2_PEN_A44
	caliber_name = ".44"
	piercing = 20 * WW2_PIERCING_MULT
	skull_burster = TRUE

/obj/projectile/bullet/modern/a22lr
	name = ".22LR bullet"
	damage = 30
	armor_penetration = WW2_PEN_A22LR
	caliber_name = ".22 LR"
	lethal_in_mouth = FALSE

/obj/projectile/bullet/modern/a45acp
	name = ".45 ACP bullet"
	damage = 55
	armor_penetration = WW2_PEN_A45ACP
	caliber_name = ".45 ACP"
	piercing = 5 * WW2_PIERCING_MULT

/obj/projectile/bullet/modern/a380
	name = ".380 ACP bullet"
	damage = 40
	armor_penetration = WW2_PEN_A380
	caliber_name = ".380 ACP"
	lethal_in_mouth = FALSE
	piercing = 5 * WW2_PIERCING_MULT

/obj/projectile/bullet/modern/a45lc
	name = ".45 Long Colt bullet"
	damage = 65
	armor_penetration = WW2_PEN_A45LC
	caliber_name = ".45 Long Colt"
	piercing = 15 * WW2_PIERCING_MULT
	skull_burster = TRUE

/obj/projectile/bullet/modern/a30
	name = ".30 light bullet"
	damage = 55
	armor_penetration = WW2_PEN_A30
	caliber_name = ".30 light"
	piercing = 25 * WW2_PIERCING_MULT

/obj/projectile/bullet/modern/a762lp
	name = "LP 7.62mm bullet"
	damage = 65
	armor_penetration = WW2_PEN_A762LP
	caliber_name = "7.62mm low powder"
	piercing = 25 * WW2_PIERCING_MULT
	skull_burster = TRUE

/obj/projectile/bullet/modern/shotgun_slug
	name = "12g shotgun slug"
	damage = 100
	spread = 2
	armor_penetration = WW2_PEN_SHOTGUN_SLUG
	caliber_name = "12 gauge slug"
	piercing = 10 * WW2_PIERCING_MULT
	skull_burster = TRUE

/obj/projectile/bullet/modern/pellet/shotgun_buckshot
	name = "buckshot pellet"
	damage = 18
	armor_penetration = WW2_PEN_SHOTGUN_BUCKSHOT
	caliber_name = "12 gauge buckshot"
	lethal_in_mouth = FALSE
	piercing = 12 * WW2_PIERCING_MULT
	skull_burster = TRUE
