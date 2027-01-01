// Muzzle flash, light, gun smoke, and the ringing left in your ears by sustained fire.
// Tuning for the ringing lives in code/__DEFINES/ww2_firearms.dm. The ringing sound is from IS12-Warfare.

/obj/item/gun/ballistic/modern
	/// How big the flash, light and smoke are, and how hard each shot is on the ears. A pistol is 1. At 0 the gun is silenced: only smoke.
	var/muzzle_blast = 1
	/// world.time before which no more smoke is made, so that automatic fire does not flood the screen.
	var/next_smoke = 0

/obj/item/gun/ballistic/modern/action/rifle
	muzzle_blast = 1.5

/obj/item/gun/ballistic/modern/action/rifle/lewis
	muzzle_blast = 1.2 // for each round of a burst

/obj/item/gun/ballistic/modern/action/rifle/dp47
	muzzle_blast = 1.2

/obj/item/gun/ballistic/modern/action/rifle/mondragon
	muzzle_blast = 0

/obj/item/gun/ballistic/modern/action/rifle/patience
	muzzle_blast = 4

/obj/item/gun/ballistic/modern/action/shotgun
	muzzle_blast = 2

/obj/item/gun/ballistic/modern/revolver/doublebarrel
	muzzle_blast = 2

/obj/item/gun/ballistic/modern/revolver/sawedoff
	muzzle_blast = 2.5

/obj/item/gun/ballistic/modern/revolver/judge
	muzzle_blast = 1.5

/obj/item/gun/ballistic/modern/revolver/mercy
	muzzle_blast = 0.5

/obj/item/gun/ballistic/modern/action/pistol/broomhandle
	muzzle_blast = 1.5

/obj/item/gun/ballistic/modern/action/pistol/jackal
	muzzle_blast = 0.5

/// Called for every shot, at any range.
/obj/item/gun/ballistic/modern/proc/show_muzzle_effects(mob/living/user, atom/target)
	var/with_smoke = world.time >= next_smoke
	if(with_smoke)
		next_smoke = world.time + 3
	user?.show_gun_blast(target, muzzle_blast, with_smoke)

/// Flash, light, smoke and noise of a shot fired by this mob. Used by guns and by the machines in code/robots.dm.
/mob/living/proc/show_gun_blast(atom/target, blast = 1, with_smoke = TRUE)
	var/turf/muzzle_turf = get_turf(src)
	if(!muzzle_turf)
		return
	var/turf/target_turf = get_turf(target)
	var/flash_angle = (target_turf && target_turf != muzzle_turf) ? Get_Angle(muzzle_turf, target_turf) : dir2angle(dir)
	if(with_smoke)
		new /obj/effect/temp_visual/ww2_gunsmoke(muzzle_turf, flash_angle, blast)
	if(blast <= 0)
		return
	new /obj/effect/temp_visual/ww2_muzzle_flash(muzzle_turf, flash_angle, blast)
	new /obj/effect/dummy/lighting_obj(muzzle_turf, "#ffb866", clamp(round(2 + blast), 3, 5), 1, 2)
	take_gun_noise(blast)
	for(var/mob/living/bystander in hearers(WW2_TINNITUS_BYSTANDER_RANGE, muzzle_turf))
		if(bystander != src)
			bystander.take_gun_noise(blast * 0.5)

/// Drawn over the lighting, so that it glows in the dark and never hides behind anyone.
/obj/effect/temp_visual/ww2_muzzle_flash
	name = "muzzle flash"
	icon = 'icons/obj/projectiles_muzzle.dmi'
	icon_state = "muzzle_bullet"
	plane = ABOVE_LIGHTING_PLANE
	layer = ABOVE_ALL_MOB_LAYER
	randomdir = FALSE
	duration = 2

/obj/effect/temp_visual/ww2_muzzle_flash/Initialize(mapload, flash_angle = 0, blast = 1)
	. = ..()
	var/size = clamp(0.6 + blast * 0.3, 0.7, 1.6)
	var/reach = 9 + 8 * size // the base of the flame stays at the muzzle, whatever its size
	pixel_x = round(sin(flash_angle) * reach)
	pixel_y = round(cos(flash_angle) * reach)
	var/matrix/turned = matrix()
	turned.Scale(size, size)
	turned.Turn(flash_angle)
	transform = turned

/// A puff that is blown out of the barrel, slows down, and drifts away.
/obj/effect/temp_visual/ww2_gunsmoke
	name = "gun smoke"
	icon_state = null
	plane = GAME_PLANE_UPPER // GAME_PLANE is drawn under people
	layer = ABOVE_ALL_MOB_LAYER
	randomdir = FALSE
	duration = 4 SECONDS

/obj/effect/temp_visual/ww2_gunsmoke/Initialize(mapload, flash_angle = 0, blast = 1)
	. = ..()
	var/heading_x = sin(flash_angle)
	var/heading_y = cos(flash_angle)
	pixel_x = round(heading_x * 18)
	pixel_y = round(heading_y * 18)
	particles = new /particles/ww2_gunsmoke
	particles.spawning = clamp(round(1 + blast), 1, 4)
	particles.velocity = generator(GEN_BOX, list(heading_x * 1.5 - 0.5, heading_y * 1.5 - 0.5, 0), list(heading_x * 4 + 0.5, heading_y * 4 + 0.5, 0), UNIFORM_RAND)
	addtimer(CALLBACK(src, PROC_REF(stop_smoking)), 2)

/obj/effect/temp_visual/ww2_gunsmoke/proc/stop_smoking()
	if(particles)
		particles.spawning = 0

/obj/effect/temp_visual/ww2_gunsmoke/Destroy()
	particles = null
	return ..()

/particles/ww2_gunsmoke
	name = "ww2_gunsmoke"
	icon = 'icons/effects/particles/smoke.dmi'
	icon_state = list("steam_cloud_1" = 1, "steam_cloud_2" = 1, "steam_cloud_3" = 1)
	color = "#d8d4cc60"
	width = 160
	height = 160
	count = 12
	spawning = 2
	lifespan = generator(GEN_NUM, 1.5 SECONDS, 3 SECONDS, UNIFORM_RAND)
	fade = 1.5 SECONDS
	scale = generator(GEN_NUM, 0.3, 0.5, UNIFORM_RAND)
	grow = 0.02
	friction = 0.2
	gravity = list(0, 0.06)
	drift = generator(GEN_SPHERE, 0, 0.08, UNIFORM_RAND)

// ---------- Ringing ears

/// Adds gunfire to this player's ears. Only the player hears the result, and it does no lasting harm.
/mob/living/proc/take_gun_noise(amount)
	if(!client || stat != CONSCIOUS || amount <= 0 || !can_hear() || get_ear_protection() > 0)
		return
	var/datum/status_effect/ww2_tinnitus/effect = has_status_effect(/datum/status_effect/ww2_tinnitus)
	if(!effect)
		apply_status_effect(/datum/status_effect/ww2_tinnitus)
		effect = has_status_effect(/datum/status_effect/ww2_tinnitus)
	effect?.add_noise(amount)

/datum/status_effect/ww2_tinnitus
	id = "ww2_tinnitus"
	alert_type = null
	tick_interval = 1 SECONDS
	/// Noise the ears have taken, from 0 to WW2_TINNITUS_MAX.
	var/noise = 0
	/// world.time of the last shot that added to it.
	var/last_shot = 0
	/// Once it starts, it only stops when the noise has worn off completely.
	var/ringing = FALSE

/datum/status_effect/ww2_tinnitus/proc/add_noise(amount)
	last_shot = world.time
	noise = min(noise + amount, WW2_TINNITUS_MAX)
	if(ringing || noise < WW2_TINNITUS_START)
		return // while it rings, tick() keeps the volume up to date
	ringing = TRUE
	var/sound/ring = sound('modular_ww2/sound/is12/ear_ring.ogg', TRUE, FALSE, CHANNEL_WW2_TINNITUS, get_volume())
	SEND_SOUND(owner, ring)
	to_chat(owner, span_warning("My ears are ringing."))

/// Quiet on purpose. Fades in and out with the noise.
/datum/status_effect/ww2_tinnitus/proc/get_volume()
	return max(1, round(noise / WW2_TINNITUS_MAX * WW2_TINNITUS_VOLUME))

/datum/status_effect/ww2_tinnitus/tick()
	if(owner.stat == DEAD)
		qdel(src)
		return
	if(world.time > last_shot + WW2_TINNITUS_GRACE)
		noise--
	if(noise <= 0)
		qdel(src)
		return
	if(ringing)
		owner.set_sound_channel_volume(CHANNEL_WW2_TINNITUS, get_volume())

/datum/status_effect/ww2_tinnitus/on_remove()
	. = ..()
	if(ringing)
		owner.stop_sound_channel(CHANNEL_WW2_TINNITUS)
