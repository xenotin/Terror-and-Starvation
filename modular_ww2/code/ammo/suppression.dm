// Bullet flight effects and suppression, adapted from IS12-Warfare (https://github.com/Project-IS12/IS12-Warfare), AGPL-3.0.
// Tuning lives in code/__DEFINES/ww2_firearms.dm.

/obj/projectile/bullet/modern
	/// Players this bullet has already rattled on its way past.
	var/list/near_missed

/obj/projectile/bullet/modern/Move(atom/newloc, dir = NONE)
	. = ..()
	if(. && fired && !QDELETED(src))
		suppress_bystanders()

/// Rattles every player within a tile of the bullet, once each.
/obj/projectile/bullet/modern/proc/suppress_bystanders()
	if(!isturf(loc) || get_dist(starting, loc) < 2) // whoever stands next to the shooter is used to it
		return
	for(var/mob/living/bystander in GLOB.player_list)
		if(bystander == firer || bystander.z != z || get_dist(bystander, src) > 1 || (bystander in near_missed))
			continue
		LAZYADD(near_missed, bystander)
		if(bystander.stat != CONSCIOUS)
			continue
		bystander.playsound_local(loc, pick(WW2_SOUND_NEAR_MISS), 70, TRUE)
		bystander.suppress(WW2_SUPPRESSION_PER_NEAR_MISS)

/// Adds suppression to a conscious player. Forced suppression ignores the limit of one near miss per tick.
/mob/living/proc/suppress(amount, forced = FALSE, message = "BULLETS SNAP PAST ME! I can barely keep my aim!")
	if(!client || stat != CONSCIOUS)
		return
	var/datum/status_effect/suppressed/effect = has_status_effect(/datum/status_effect/suppressed)
	if(!effect)
		apply_status_effect(/datum/status_effect/suppressed)
		effect = has_status_effect(/datum/status_effect/suppressed)
		to_chat(src, span_userdanger(message))
	effect?.add_level(amount, forced)

/// Degrees of extra spread this mob's guns suffer from being under fire.
/mob/living/proc/get_suppression_spread()
	var/datum/status_effect/suppressed/effect = has_status_effect(/datum/status_effect/suppressed)
	return effect ? effect.level * WW2_SUPPRESSION_SPREAD : 0

/// Share of this mob's skill at hitting a chosen body part that is left under fire, from 0 to 1.
/mob/living/proc/get_suppression_zone_share()
	var/datum/status_effect/suppressed/effect = has_status_effect(/datum/status_effect/suppressed)
	return effect ? max(0, 1 - effect.level * WW2_SUPPRESSION_ZONE_LOSS) : 1

/datum/status_effect/suppressed
	id = "ww2_suppressed"
	alert_type = null
	tick_interval = 1 SECONDS
	/// From 1 to WW2_SUPPRESSION_MAX.
	var/level = 0
	/// world.time of the last bullet that added to it.
	var/last_shot = 0

/datum/status_effect/suppressed/proc/add_level(amount, forced = FALSE)
	if(!forced && last_shot == world.time) // a load of buckshot counts once
		return
	last_shot = world.time
	level = min(level + amount, WW2_SUPPRESSION_MAX)
	shake_camera(owner, 3, 1)
	update_overlay()

/datum/status_effect/suppressed/tick()
	if(world.time < last_shot + WW2_SUPPRESSION_GRACE)
		return
	level--
	if(level <= 0)
		qdel(src)
		return
	update_overlay()

/datum/status_effect/suppressed/on_remove()
	. = ..()
	owner.clear_fullscreen("ww2_suppressed")

/// The edges of the screen close in as the level rises.
/datum/status_effect/suppressed/proc/update_overlay()
	owner.overlay_fullscreen("ww2_suppressed", /atom/movable/screen/fullscreen/oxy, min(level + 2, 7))
