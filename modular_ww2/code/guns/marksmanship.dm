// How well somebody shoots, from their Firearms skill and Perception together. Applies to these guns and to the older smokepowder ones.
// Tuning is in code/__DEFINES/ww2_firearms.dm.

/// From 0, hopeless, to 1, never misses an aimed shot, save for heads at a distance. Master Firearms with 15 Perception is exactly 1.
/mob/living/proc/get_marksmanship()
	var/score = get_skill_level(/datum/skill/combat/firearms) * WW2_MARKSMANSHIP_PER_SKILL + (STAPER - WW2_MARKSMANSHIP_PER_FLOOR) * WW2_MARKSMANSHIP_PER_PERCEPTION
	if(buckled) // mounted, mostly
		score -= WW2_MARKSMANSHIP_MOUNTED_PENALTY
	return clamp(score / 100, 0, 1)

/// How far a shot can stray to either side, in degrees.
/mob/living/proc/get_shot_error(obj/item/gun/weapon)
	var/marksmanship = get_marksmanship()
	. = (1 - marksmanship) * WW2_MAX_SKILL_ERROR
	. += get_suppression_spread() // however good the shooter
	var/obj/item/gun/ballistic/modern/modern_gun = weapon
	if(!istype(modern_gun)) // the smokepowder guns handle hurried shots themselves
		return
	. += (1 - get_aim_progress()) * WW2_MAX_UNAIMED_ERROR * (1.25 - 0.75 * marksmanship)
	. += modern_gun.get_sustained_error() * (1.5 - marksmanship)

/// From 0, shooting from the hip, to 1, fully aimed.
/mob/living/proc/get_aim_progress()
	return client ? clamp(client.chargedprog, 0, 100) / 100 : 1

/// The body part a shot lands on. Poor shots, hurried shots and long shots hit something else.
/mob/living/proc/roll_shot_zone(aimed_zone, distance, obj/item/gun/weapon)
	if(!aimed_zone)
		return BODY_ZONE_CHEST
	var/skill_share = get_marksmanship() * get_suppression_zone_share()
	if(istype(weapon, /obj/item/gun/ballistic/modern))
		skill_share *= 0.5 + 0.5 * get_aim_progress()
	var/chance = WW2_ZONE_CHANCE_MIN + (100 - WW2_ZONE_CHANCE_MIN) * skill_share
	chance -= max(0, distance - 5) * WW2_ZONE_CHANCE_PER_TILE * (1 - skill_share)
	var/parent_zone = check_zone(aimed_zone)
	// A head is a small target, and smaller with every pace, however good the shooter.
	if(parent_zone == BODY_ZONE_HEAD && !prob(100 * clamp(1 - max(0, distance - WW2_HEADSHOT_SURE_RANGE) * WW2_HEADSHOT_LOSS_PER_TILE, WW2_HEADSHOT_MIN_SHARE, 1)))
		return stray_shot_zone(parent_zone)
	if(aimed_zone in list(BODY_ZONE_PRECISE_R_EYE, BODY_ZONE_PRECISE_L_EYE, BODY_ZONE_PRECISE_SKULL, BODY_ZONE_PRECISE_EARS, BODY_ZONE_PRECISE_NOSE, BODY_ZONE_PRECISE_MOUTH))
		if(prob(chance * WW2_ZONE_FACE_MULT))
			return aimed_zone
	else if(prob(chance))
		return aimed_zone
	if(parent_zone != aimed_zone && prob(chance))
		return parent_zone
	return stray_shot_zone(parent_zone)

/// Where a shot lands when it misses the part it was aimed at.
/proc/stray_shot_zone(missed_zone)
	var/list/other_zones = list(BODY_ZONE_CHEST = 4, BODY_ZONE_L_ARM = 2, BODY_ZONE_R_ARM = 2, BODY_ZONE_L_LEG = 2, BODY_ZONE_R_LEG = 2, BODY_ZONE_HEAD = 1)
	other_zones -= missed_zone
	return pickweight(other_zones)

/// Shown when looking over a gun.
/mob/living/proc/get_marksmanship_text()
	switch(get_marksmanship())
		if(1 to INFINITY)
			return span_info("I never miss an aimed shot, save for heads at a distance.")
		if(0.8 to 1)
			return span_info("I am a crack shot.")
		if(0.55 to 0.8)
			return span_info("I am a good shot.")
		if(0.3 to 0.55)
			return span_warning("I am a middling shot.")
	return span_warning("I would be lucky to hit anything with this.")

// Both kinds of cartridge work the same way. The whole charge of a shotgun strays together, and each pellet picks its own body part.

/obj/item/ammo_casing/modern
	/// How far this shot strays, in degrees. Negative is to the left.
	var/aim_error = 0

/obj/item/ammo_casing/modern/fire_casing(atom/target, mob/living/user, params, distro, quiet, zone_override, spread, atom/fired_from)
	aim_error = roll_aim_error(target, user, zone_override, fired_from)
	return ..()

/obj/item/ammo_casing/modern/ready_proj(atom/target, mob/living/user, quiet, zone_override = "", atom/fired_from)
	..()
	aim_projectile(target, user, zone_override, fired_from)

/obj/item/ammo_casing/modern/throw_proj(atom/target, turf/targloc, mob/living/user, params, spread)
	return ..(target, targloc, user, params, spread + aim_error)

/obj/item/ammo_casing/caseless/bullet
	/// How far this shot strays, in degrees. Negative is to the left.
	var/aim_error = 0

/obj/item/ammo_casing/caseless/bullet/fire_casing(atom/target, mob/living/user, params, distro, quiet, zone_override, spread, atom/fired_from)
	aim_error = roll_aim_error(target, user, zone_override, fired_from)
	return ..()

/obj/item/ammo_casing/caseless/bullet/ready_proj(atom/target, mob/living/user, quiet, zone_override = "", atom/fired_from)
	..()
	aim_projectile(target, user, zone_override, fired_from)

/obj/item/ammo_casing/caseless/bullet/throw_proj(atom/target, turf/targloc, mob/living/user, params, spread)
	return ..(target, targloc, user, params, spread + aim_error)

/// Somebody down or unconscious within arm's reach can't be missed. Neither can the shooter's own mouth, the only part they can aim at on themselves.
/obj/item/ammo_casing/proc/is_helpless_target(mob/living/target, mob/living/user)
	if(target == user)
		return TRUE
	return isliving(target) && user.Adjacent(target) && (target.stat || !(target.mobility_flags & MOBILITY_STAND))

/// Small errors are likelier than big ones. Finishing shots, which pick their own spot, never stray.
/obj/item/ammo_casing/proc/roll_aim_error(atom/target, mob/living/user, zone_override, atom/fired_from)
	if(!isliving(user) || zone_override || is_helpless_target(target, user))
		return 0
	return (rand() - rand()) * user.get_shot_error(fired_from)

/obj/item/ammo_casing/proc/aim_projectile(atom/target, mob/living/user, zone_override, atom/fired_from)
	if(!BB || !isliving(user) || zone_override)
		return
	if(!is_helpless_target(target, user))
		BB.def_zone = user.roll_shot_zone(BB.def_zone, get_dist(user, target), fired_from)
	BB.true_aim = TRUE // the roll above replaces the usual one on impact

/// Hitting living people and creatures teaches the shooter.
/obj/projectile/bullet/modern/proc/train_shooter(mob/living/target)
	var/mob/living/shooter = firer
	if(!isliving(shooter) || !shooter.mind || shooter == target || target.stat == DEAD)
		return
	if(!can_train_combat_skill(shooter, /datum/skill/combat/firearms, SKILL_LEVEL_EXPERT))
		return
	var/obj/item/gun/ballistic/modern/weapon = fired_from
	var/lesson = (istype(weapon) && weapon.full_auto) ? 0.5 : 2
	if(istype(src, /obj/projectile/bullet/modern/pellet))
		lesson = 0.4
	shooter.mind.add_sleep_experience(/datum/skill/combat/firearms, shooter.STAINT * lesson)
