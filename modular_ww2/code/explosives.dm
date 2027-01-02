// Hand grenades and charges, ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0.
// Fragments go through the ballistic armor system. See modular_ww2/README.md for what differs from Temperance.

#define WW2_SOUND_BIG_EXPLOSION list('modular_ww2/sound/explosives/arty1.ogg', 'modular_ww2/sound/explosives/arty2.ogg', 'modular_ww2/sound/explosives/arty3.ogg', 'modular_ww2/sound/explosives/arty4.ogg', 'modular_ww2/sound/explosives/arty5.ogg', 'modular_ww2/sound/explosives/arty6.ogg')
#define WW2_SOUND_BOTTLE_EXPLOSION list('sound/misc/explode/bottlebomb (1).ogg', 'sound/misc/explode/bottlebomb (2).ogg')
#define WW2_SOUND_GRENADE_PIN list('modular_ww2/sound/explosives/pin1.ogg', 'modular_ww2/sound/explosives/pin2.ogg')
/// Most fragments that wound one person lying on, holding or standing over a grenade. The body soaks up the rest.
#define WW2_MAX_CONTACT_FRAGMENTS 12

// ---------- Fragments

/obj/projectile/bullet/modern/pellet/shrapnel
	name = "grenade fragment"
	caliber_name = "grenade fragment"
	damage = 45
	piercing = 10 * WW2_PIERCING_MULT
	armor_penetration = PEN_MEDIUM
	tile_dropoff = 3
	range = 7
	woundclass = BCLASS_CUT
	muzzle_type = null
	ignore_source_check = TRUE // whoever threw it is not safe from it
	log_override = TRUE // the explosion is logged instead of every fragment

/// Dozens of fragments fly at once, so they do not each count as a near miss.
/obj/projectile/bullet/modern/pellet/shrapnel/suppress_bystanders()
	return

/// Throws one fragment at every tile on the edge of the radius. People on the grenade's own tile catch many of them,
/// and shield everyone else from those. max_contact is the most that wound any one of them.
/proc/ww2_throw_shrapnel(atom/source, radius, mob/thrower, fragment_type = /obj/projectile/bullet/modern/pellet/shrapnel, max_contact = WW2_MAX_CONTACT_FRAGMENTS)
	var/turf/origin = get_turf(source)
	if(!origin || radius < 1)
		return
	var/obj/projectile/bullet/modern/pellet/shrapnel/kind = fragment_type
	var/spares_thrower = !initial(kind.ignore_source_check)
	var/list/chances = list()
	for(var/mob/living/victim in origin)
		if(spares_thrower && victim == thrower)
			continue
		if(victim.lying)
			chances[victim] = 90 // lying on it
		else if(!isturf(source) && !isturf(source.loc))
			chances[victim] = 65 // holding it
		else
			chances[victim] = 30
	var/list/caught = list()
	for(var/turf/edge as anything in RANGE_TURFS(radius, origin) - RANGE_TURFS(radius - 1, origin))
		var/mob/living/struck
		for(var/mob/living/victim as anything in chances)
			if(!QDELETED(victim) && prob(chances[victim]))
				struck = victim
				break
		if(struck && caught[struck] >= max_contact)
			continue
		var/obj/projectile/bullet/modern/pellet/shrapnel/fragment = new fragment_type(origin)
		fragment.firer = thrower
		fragment.range = radius + 1
		fragment.def_zone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG, BODY_ZONE_CHEST, BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM)
		if(struck)
			caught[struck] += 1
			struck.bullet_act(fragment, fragment.def_zone)
			if(!QDELETED(fragment))
				qdel(fragment)
			continue
		fragment.preparePixelProjectile(edge, origin)
		fragment.fire()

// ---------- Hand grenades: use in hand to pull the pin, then throw

/obj/item/ww2_grenade
	name = "grenade"
	icon = 'modular_ww2/icons/explosives.dmi'
	icon_state = "stick-nade"
	w_class = WEIGHT_CLASS_NORMAL
	slot_flags = ITEM_SLOT_HIP
	throwforce = 0
	throw_speed = 0.5
	throw_range = 7
	grid_width = 32
	grid_height = 64
	/// Time from pulling the pin to going off.
	var/fuze = 4 SECONDS
	var/armed = FALSE
	/// Who pulled the pin, for the logs.
	var/mob/armed_by

/obj/item/ww2_grenade/Destroy()
	armed_by = null
	return ..()

/obj/item/ww2_grenade/attack_self(mob/user)
	. = ..()
	if(armed)
		to_chat(user, span_warning("The pin is already out! Throw it!"))
		return
	arm(user)

/obj/item/ww2_grenade/ex_act()
	detonate()

/obj/item/ww2_grenade/proc/arm(mob/user)
	if(armed)
		return
	armed = TRUE
	armed_by = user
	icon_state = "[initial(icon_state)]_active"
	playsound(src, pick(WW2_SOUND_GRENADE_PIN), 100)
	user?.visible_message(span_danger("[user] pulls the pin on [src]!"), span_userdanger("I pull the pin on [src]!"))
	if(user)
		log_combat(user, null, "armed", src, "in [get_area_name(src, TRUE)]")
	addtimer(CALLBACK(src, PROC_REF(detonate)), fuze)
	if(ismob(loc))
		var/mob/holder = loc
		holder.update_inv_hands()

/obj/item/ww2_grenade/proc/detonate()
	if(QDELETED(src))
		return
	var/turf/epicenter = get_turf(src)
	if(epicenter)
		go_off(epicenter)
	qdel(src)

/// What this grenade does. Handled per type.
/obj/item/ww2_grenade/proc/go_off(turf/epicenter)
	return

/obj/item/ww2_grenade/frag
	name = "'Molon Labe' fragmentation grenade"
	desc = "Four seconds. A lumpy shaped shrapnel shitter. Take care not to hit yourself."
	icon_state = "pineapple-nade"
	var/fragment_radius = 6

/obj/item/ww2_grenade/frag/go_off(turf/epicenter)
	epicenter.visible_message(span_danger("[src] explodes!"))
	ww2_throw_shrapnel(src, fragment_radius, armed_by)
	explosion(epicenter, heavy_impact_range = 1, light_impact_range = 1, flash_range = 0, soundin = pick(WW2_SOUND_BIG_EXPLOSION), cause = src, culprit = armed_by)

/obj/item/ww2_grenade/gas
	name = "Mk.7 'Laconic' gas grenade"
	desc = "Five seconds. Lung-destroying smoke. Marked with a green stripe."
	icon_state = "gas-nade"
	fuze = 5 SECONDS
	var/smoke_type = /datum/effect_system/smoke_spread/ww2_gas
	var/smoke_radius = 3

/obj/item/ww2_grenade/gas/go_off(turf/epicenter)
	playsound(epicenter, 'sound/items/smokebomb.ogg', 50)
	var/datum/effect_system/smoke_spread/smoke = new smoke_type
	smoke.set_up(smoke_radius, epicenter)
	smoke.start()
	new /obj/item/ash(epicenter)

/obj/item/ww2_grenade/gas/smoke
	name = "Mk.7 'Laconic' smoke grenade"
	desc = "Two seconds. Vision-obscuring smoke."
	icon_state = "stick-nade"
	fuze = 2 SECONDS
	smoke_type = /datum/effect_system/smoke_spread/ww2_screen

/// Harmless, so that you can advance through your own smoke. Counted in ticks of two seconds.
/obj/effect/particle_effect/smoke/ww2_screen
	lifetime = 12

/datum/effect_system/smoke_spread/ww2_screen
	effect_type = /obj/effect/particle_effect/smoke/ww2_screen

/// Staying in it kills. Running out of it, or holding your breath, does not.
/obj/effect/particle_effect/smoke/ww2_gas
	color = "#666244"
	lifetime = 10

/obj/effect/particle_effect/smoke/ww2_gas/smoke_mob(mob/living/carbon/victim)
	. = ..()
	if(!.)
		return
	victim.adjustFireLoss(5, 0)
	if(HAS_TRAIT(victim, TRAIT_HOLDBREATH))
		return
	victim.adjustToxLoss(10, 0)
	victim.emote("cough")

/datum/effect_system/smoke_spread/ww2_gas
	effect_type = /obj/effect/particle_effect/smoke/ww2_gas

// ---------- Lit charges: set fire to the fuse, then throw or run

/datum/looping_sound/ww2_fuse
	start_sound = list('modular_ww2/sound/explosives/fuselight.ogg')
	start_length = 10
	mid_sounds = list('modular_ww2/sound/explosives/fuseburn.ogg')
	mid_length = 90
	extra_range = 4

/obj/item/bomb/ww2
	name = "explosive charge"
	icon = 'modular_ww2/icons/explosives.dmi'
	icon_state = "tnt_stick"
	dropshrink = 1
	prob2fail = 3
	/// Goes off when it lands, if it is lit.
	var/impact = FALSE
	/// Can be put out by hand.
	var/snuffable = FALSE
	var/devastation_radius = 0
	var/heavy_radius = 0
	var/light_radius = 0
	var/flame_radius = 0
	var/datum/looping_sound/ww2_fuse/fuse_sound

/obj/item/bomb/ww2/Initialize(mapload)
	. = ..()
	fuze = rand(60, 80) // in ticks of a fifth of a second
	fuse_sound = new(src, FALSE)

/obj/item/bomb/ww2/Destroy()
	QDEL_NULL(fuse_sound)
	return ..()

/obj/item/bomb/ww2/attack_self(mob/user)
	. = ..()
	if(snuffable)
		snuff()

/obj/item/bomb/ww2/light()
	if(lit)
		return
	. = ..()
	fuse_sound?.start()

/obj/item/bomb/ww2/snuff()
	if(!lit)
		return
	. = ..()
	icon_state = initial(icon_state)
	fuse_sound?.stop()
	if(ismob(loc))
		var/mob/holder = loc
		holder.update_inv_hands()

/// The parent calls this without skipprob whenever it lands after a throw.
/obj/item/bomb/ww2/explode(skipprob)
	if(QDELETED(src))
		return FALSE
	if(!skipprob)
		if(!impact || !lit)
			return FALSE
		if(prob(prob2fail))
			snuff()
			return FALSE
	STOP_PROCESSING(SSfastprocess, src)
	var/turf/epicenter = get_turf(src)
	qdel(src)
	if(!epicenter)
		return FALSE
	explosion(epicenter, devastation_radius, heavy_radius, light_radius, flame_range = flame_radius, soundin = pick(get_explosion_sounds()), cause = src)
	return TRUE

/obj/item/bomb/ww2/proc/get_explosion_sounds()
	return WW2_SOUND_BIG_EXPLOSION

/obj/item/bomb/ww2/molotov
	name = "Kalarian Cocktail"
	desc = "An ingenious Kalarian design; simply light and throw."
	icon_state = "bbomb"
	impact = TRUE
	light_radius = 2
	flame_radius = 2

/obj/item/bomb/ww2/molotov/get_explosion_sounds()
	return WW2_SOUND_BOTTLE_EXPLOSION

/obj/item/bomb/ww2/dynamite
	name = "dynamite"
	desc = "A curious concoction of explosive powders packed into a tight container. Has a wide variety of uses when considering the destructive capability, though it's pretty easy to avoid on its own."
	devastation_radius = 2
	heavy_radius = 2
	light_radius = 2

/obj/item/bomb/ww2/satchel
	name = "satchel charge"
	desc = "A heavy bag of explosives. Stay very far away from this thing. Seriously. The fuse can be pinched out by hand."
	icon_state = "satchel_bomb"
	throw_range = 3
	snuffable = TRUE
	devastation_radius = 4
	heavy_radius = 5
	light_radius = 5

#undef WW2_SOUND_BIG_EXPLOSION
#undef WW2_SOUND_BOTTLE_EXPLOSION
#undef WW2_SOUND_GRENADE_PIN
#undef WW2_MAX_CONTACT_FRAGMENTS
