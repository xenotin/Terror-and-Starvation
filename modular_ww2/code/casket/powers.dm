// Powers of the EXHUMATION suit. Cooldowns count from the moment a power is used.

/datum/action/casket
	name = "casket power"
	check_flags = AB_CHECK_CONSCIOUS
	button_icon = 'modular_ww2/icons/casket/casket.dmi'
	button_icon_state = "power"
	/// Short name on the visor. Powers without one are not listed there.
	var/hud_name
	/// How long until it can be used again.
	var/cooldown = 0
	/// world.time at which it can be used again.
	var/ready_at = 0
	var/obj/item/storage/backpack/rogue/ordinator_casket/casket

/datum/action/casket/New(Target)
	casket = Target
	return ..()

/datum/action/casket/Destroy()
	. = ..()
	casket = null

/datum/action/casket/IsAvailable()
	return ..() && world.time >= ready_at && casket && casket.wearer && casket.wearer.sealed_casket == casket

/datum/action/casket/Trigger(trigger_flags)
	. = ..()
	if(!.)
		return
	use_power()
	refresh_status()

/// Called when the button is pressed and the power is ready.
/datum/action/casket/proc/use_power()
	return

/// Called when the suit opens.
/datum/action/casket/proc/shut_down()
	return

/// Called every second while the suit is sealed.
/datum/action/casket/proc/tick()
	refresh_status()

/datum/action/casket/proc/refresh_status()
	build_all_button_icons(UPDATE_BUTTON_STATUS)

/// Text and color for the visor.
/datum/action/casket/proc/get_status()
	if(world.time < ready_at)
		return list(casket_time_text(ready_at - world.time), CASKET_COLOR_WAIT)
	return list("READY", CASKET_COLOR)

/datum/action/casket/update_button_status(atom/movable/screen/movable/action_button/current_button, force = FALSE)
	. = ..()
	current_button.maptext = (world.time < ready_at) ? MAPTEXT(casket_time_text(ready_at - world.time)) : null

/proc/casket_time_text(deciseconds)
	var/seconds = CEILING(deciseconds / 10, 1)
	if(seconds < 60)
		return "[seconds]s"
	return "[round(seconds / 60)]:[seconds % 60 < 10 ? "0" : ""][seconds % 60]"

// ---------- Powers that stay on

/datum/action/casket/toggled
	var/active = FALSE
	/// How long it lasts. 0 means until it is switched off.
	var/duration = 0
	/// world.time at which it runs out.
	var/ends_at = 0
	/// Drawn on the suit while active.
	var/suit_overlay
	var/suit_overlay_layer = HALO_LAYER

/datum/action/casket/toggled/IsAvailable()
	return ..() || (active && !duration && owner?.stat == CONSCIOUS)

/datum/action/casket/toggled/use_power()
	if(active)
		switch_off()
		return
	if(!can_switch_on())
		return
	active = TRUE
	ends_at = world.time + duration
	ready_at = world.time + cooldown
	on_activate(casket.wearer)
	casket.update_suit_overlay()

/datum/action/casket/toggled/proc/switch_off()
	if(!active)
		return
	active = FALSE
	on_deactivate(casket.wearer)
	casket.update_suit_overlay()
	refresh_status()

/datum/action/casket/toggled/shut_down()
	switch_off()

/datum/action/casket/toggled/tick()
	if(active && duration && world.time >= ends_at)
		switch_off()
	return ..()

/datum/action/casket/toggled/get_status()
	if(active)
		return list(duration ? casket_time_text(max(0, ends_at - world.time)) : "ACTIVE", CASKET_COLOR_ACTIVE)
	return ..()

/// Explains itself to the wearer when it returns FALSE.
/datum/action/casket/toggled/proc/can_switch_on()
	return TRUE

/datum/action/casket/toggled/proc/on_activate(mob/living/carbon/human/wearer)
	return

/datum/action/casket/toggled/proc/on_deactivate(mob/living/carbon/human/wearer)
	return

/// Everything a vampire elder gets from Celerity 5, without the vitae.
/datum/action/casket/toggled/warp
	name = "Warp"
	desc = "Bend the distance and move at inhuman speed, for as long as you like. Press again to stop."
	button_icon_state = "warp"
	hud_name = "WARP"

/datum/action/casket/toggled/warp/can_switch_on()
	if(casket.wearer.has_status_effect(/datum/status_effect/buff/celerity))
		to_chat(owner, span_warning("I am already moving that fast."))
		return FALSE
	return TRUE

/datum/action/casket/toggled/warp/on_activate(mob/living/carbon/human/wearer)
	wearer.add_movespeed_modifier(CASKET_TRAIT, multiplicative_slowdown = -0.35)
	wearer.apply_status_effect(/datum/status_effect/buff/celerity, 5)
	RegisterSignal(wearer, COMSIG_MOVABLE_MOVED, PROC_REF(leave_trail))
	ADD_TRAIT(wearer, TRAIT_LEAPER, CASKET_TRAIT)
	ADD_TRAIT(wearer, TRAIT_DODGEEXPERT, CASKET_TRAIT)
	playsound(wearer, 'sound/magic/timeforward.ogg', 40, TRUE)
	wearer.visible_message(span_warning("[wearer] starts moving at inhuman speed, every action a blur!"))

/datum/action/casket/toggled/warp/on_deactivate(mob/living/carbon/human/wearer)
	wearer.remove_movespeed_modifier(CASKET_TRAIT)
	wearer.remove_status_effect(/datum/status_effect/buff/celerity)
	UnregisterSignal(wearer, COMSIG_MOVABLE_MOVED)
	REMOVE_TRAIT(wearer, TRAIT_LEAPER, CASKET_TRAIT)
	REMOVE_TRAIT(wearer, TRAIT_DODGEEXPERT, CASKET_TRAIT)
	playsound(wearer, 'sound/magic/timestop.ogg', 40, TRUE)

/datum/action/casket/toggled/warp/proc/leave_trail(mob/living/source, atom/old_loc)
	SIGNAL_HANDLER
	if(isturf(old_loc) && get_dist(old_loc, source) <= 1) // not for teleports
		new /obj/effect/temp_visual/decoy/warp_trail(old_loc, source)

/// Blue when it appears, green as it fades. From the drug "TWitch" in NovaSector (https://github.com/NovaSector/NovaSector), AGPL-3.0.
/obj/effect/temp_visual/decoy/warp_trail
	duration = 8

/obj/effect/temp_visual/decoy/warp_trail/Initialize(mapload, atom/mimiced_atom)
	. = ..()
	name = ""
	color = list(1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1, 0,0.1,0.4,0)
	alpha = 210
	animate(src, color = list(1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1, 0,0.5,0,0), alpha = 0, time = duration, easing = EASE_OUT)

/// Turns aside every projectile and thrown object.
/datum/action/casket/toggled/ward
	name = "Ward"
	desc = "For 60 seconds, everything shot or thrown at you is flung elsewhere."
	button_icon_state = "wardbutton"
	hud_name = "WARD"
	duration = 60 SECONDS
	cooldown = 3 MINUTES
	suit_overlay = "ward"

/datum/action/casket/toggled/ward/on_activate(mob/living/carbon/human/wearer)
	playsound(wearer, 'modular_ww2/sound/casket/mech_shield_raise.ogg', 60, FALSE)
	wearer.visible_message(span_danger("A pale ward snaps shut around [wearer]!"), span_notice("The ward closes around me."))

/datum/action/casket/toggled/ward/on_deactivate(mob/living/carbon/human/wearer)
	playsound(wearer, 'modular_ww2/sound/casket/mech_shield_drop.ogg', 60, FALSE)
	wearer.visible_message(span_warning("The ward around [wearer] fades."), span_userdanger("My ward has failed!"))

/// Shows and sounds a deflection, at most a few times a second.
/datum/action/casket/toggled/ward/proc/show_deflection(atom/movable/deflected)
	var/mob/living/carbon/human/wearer = casket.wearer
	if(wearer.mob_timers["casket_ward"] && world.time < wearer.mob_timers["casket_ward"] + 2)
		return
	wearer.mob_timers["casket_ward"] = world.time
	playsound(wearer, 'modular_ww2/sound/casket/mech_shield_deflect.ogg', 60, TRUE)
	wearer.visible_message(span_danger("[deflected] glances off the ward around [wearer]!"), span_notice("[deflected] glances off my ward."))

/mob/living/carbon/human/bullet_act(obj/projectile/P, def_zone = BODY_ZONE_CHEST)
	if(!sealed_casket?.ward?.active || P.unstoppable)
		return ..()
	sealed_casket.ward.show_deflection(P)
	var/new_angle = P.Angle + rand(120, 240)
	while(new_angle > 180)
		new_angle -= 360
	P.arcshot = FALSE
	P.starting = get_turf(src)
	P.original = get_ranged_target_turf(src, pick(GLOB.alldirs), 5)
	P.firer = src
	P.setAngle(new_angle)
	return BULLET_ACT_FORCE_PIERCE

/mob/living/carbon/human/hitby(atom/movable/AM, skipcatch = FALSE, hitpush = TRUE, blocked = FALSE, datum/thrownthing/throwingdatum, damage_flag = "blunt")
	if(!sealed_casket?.ward?.active || !throwingdatum)
		return ..()
	sealed_casket.ward.show_deflection(AM)
	// It is still being moved by the first throw, so throw it again a moment later.
	addtimer(CALLBACK(AM, TYPE_PROC_REF(/atom/movable, throw_at), get_ranged_target_turf(src, pick(GLOB.alldirs), 6), 6, 2, src), 1)
	return TRUE

// ---------- Horn

/datum/action/casket/horn
	name = "Sound the Horn"
	desc = "Dazes everyone within 5 tiles for 10 seconds, friends included. You can also type *horn."
	button_icon_state = "horn"
	hud_name = "HORN"
	cooldown = 60 SECONDS

/datum/action/casket/horn/use_power()
	owner.emote("horn", intentional = TRUE)

/datum/action/casket/horn/proc/blow()
	var/mob/living/carbon/human/wearer = casket.wearer
	ready_at = world.time + cooldown
	refresh_status()
	playsound(wearer, 'modular_ww2/sound/casket/horn.ogg', 100, FALSE, 14)
	for(var/mob/living/victim in range(5, wearer))
		if(victim == wearer || victim.stat == DEAD)
			continue
		victim.apply_status_effect(/datum/status_effect/debuff/dazed/casket_horn)
		shake_camera(victim, 10, 2)
		to_chat(victim, span_userdanger("The horn rattles my skull! I can't think!"))

/datum/status_effect/debuff/dazed/casket_horn
	duration = 10 SECONDS

/datum/emote/living/casket_horn
	key = "horn"
	key_third_person = "horns"
	message = "sounds a horn from within the sarcophagus!"
	emote_type = EMOTE_AUDIBLE
	muzzle_ignore = TRUE

/datum/emote/living/casket_horn/can_run_emote(mob/user, status_check = TRUE, intentional)
	. = ..()
	if(!. || !ishuman(user))
		return FALSE
	var/mob/living/carbon/human/blower = user
	return !!blower.sealed_casket?.horn?.IsAvailable()

/datum/emote/living/casket_horn/run_emote(mob/user, params, type_override, intentional = FALSE, targetted = FALSE, anthro_noise = FALSE, travel = null, erp = FALSE)
	. = ..()
	if(!.)
		return
	var/mob/living/carbon/human/blower = user
	blower.sealed_casket.horn.blow()

// ---------- Jetpack

/datum/action/casket/toggled/jetpack
	name = "Jetpack"
	desc = "Fly for 60 seconds, with buttons to go up and down. It ends early if you fall over or are tied to something."
	button_icon_state = "jetpack"
	hud_name = "JETPACK"
	duration = 60 SECONDS
	cooldown = 2 MINUTES
	suit_overlay = "jet"
	suit_overlay_layer = BACK_LAYER
	var/warned = FALSE
	var/datum/action/casket_climb/up/climb
	var/datum/action/casket_climb/descend

/datum/action/casket/toggled/jetpack/Destroy()
	QDEL_NULL(climb)
	QDEL_NULL(descend)
	return ..()

/datum/action/casket/toggled/jetpack/proc/is_grounded(mob/living/carbon/human/wearer)
	return wearer.buckled || !(wearer.mobility_flags & MOBILITY_STAND)

/datum/action/casket/toggled/jetpack/can_switch_on()
	var/mob/living/carbon/human/wearer = casket.wearer
	if(wearer.movement_type & FLYING)
		to_chat(wearer, span_warning("I am already in the air."))
		return FALSE
	if(is_grounded(wearer) || wearer.pulledby)
		to_chat(wearer, span_warning("I need to be standing and free to lift off."))
		return FALSE
	return TRUE

/datum/action/casket/toggled/jetpack/on_activate(mob/living/carbon/human/wearer)
	warned = FALSE
	wearer.movement_type |= FLYING
	wearer.flying = TRUE
	wearer.remove_movespeed_modifier(MOVESPEED_ID_LIVING_TURF_SPEEDMOD)
	wearer.float(TRUE)
	playsound(wearer, 'modular_ww2/sound/casket/jetpack.ogg', 70, FALSE)
	climb = new(src)
	climb.Grant(wearer)
	descend = new(src)
	descend.Grant(wearer)
	wearer.visible_message(span_danger("[wearer] rises on a column of pale fire!"), span_notice("The jets catch, and I leave the ground."))

/datum/action/casket/toggled/jetpack/on_deactivate(mob/living/carbon/human/wearer)
	QDEL_NULL(climb)
	QDEL_NULL(descend)
	wearer.movement_type &= ~FLYING
	wearer.flying = FALSE
	wearer.float(FALSE)
	to_chat(wearer, span_warning("The jets cut out."))
	var/turf/below = get_turf(wearer)
	below?.zFall(wearer)

/datum/action/casket/toggled/jetpack/tick()
	if(active)
		if(is_grounded(casket.wearer))
			switch_off()
		else if(!warned && ends_at - world.time <= 10 SECONDS)
			warned = TRUE
			to_chat(casket.wearer, span_userdanger("JETS FAILING IN 10 SECONDS. LAND."))
	return ..()

/datum/action/casket_climb
	name = "Descend"
	desc = "Fly down one floor."
	check_flags = AB_CHECK_CONSCIOUS
	button_icon = 'modular_ww2/icons/casket/casket.dmi'
	button_icon_state = "descend"
	var/direction = DOWN
	var/climbing = FALSE

/datum/action/casket_climb/up
	name = "Climb"
	desc = "Fly up one floor."
	button_icon_state = "climb"
	direction = UP

/datum/action/casket_climb/Trigger(trigger_flags)
	. = ..()
	if(. && !climbing)
		INVOKE_ASYNC(src, PROC_REF(climb))

/datum/action/casket_climb/proc/climb()
	var/mob/living/flyer = owner
	if(flyer.pulledby)
		to_chat(flyer, span_warning("Something is holding me down!"))
		return
	climbing = TRUE
	if(do_after(flyer, 1 SECONDS, FALSE, flyer) && !QDELETED(src) && !flyer.pulledby)
		flyer.zMove(direction, TRUE)
	climbing = FALSE

// ---------- Headlamp and thermal visor

/datum/action/casket/toggled/headlamp
	name = "Headlamp"
	desc = "Lights your way."
	button_icon_state = "headlamp"
	suit_overlay = "lamp"

/datum/action/casket/toggled/headlamp/on_activate(mob/living/carbon/human/wearer)
	casket.set_light(8, 4, 1, l_color = "#cfeef5", l_on = TRUE)
	playsound(wearer, 'sound/items/visor.ogg', 40, TRUE)

/datum/action/casket/toggled/headlamp/on_deactivate(mob/living/carbon/human/wearer)
	casket.set_light(l_on = FALSE)
	playsound(wearer, 'sound/items/visor.ogg', 40, TRUE)

/datum/action/casket/toggled/thermal_visor
	name = "Thermal Visor"
	desc = "See the living through walls, and see in the dark."
	button_icon_state = "thermal"

/datum/action/casket/toggled/thermal_visor/on_activate(mob/living/carbon/human/wearer)
	ADD_TRAIT(wearer, TRAIT_THERMAL_VISION, CASKET_TRAIT)
	ADD_TRAIT(wearer, TRAIT_DARKVISION, CASKET_TRAIT)
	wearer.update_sight()
	playsound(wearer, 'sound/items/visor.ogg', 40, TRUE)

/datum/action/casket/toggled/thermal_visor/on_deactivate(mob/living/carbon/human/wearer)
	REMOVE_TRAIT(wearer, TRAIT_THERMAL_VISION, CASKET_TRAIT)
	REMOVE_TRAIT(wearer, TRAIT_DARKVISION, CASKET_TRAIT)
	wearer.update_sight()
	playsound(wearer, 'sound/items/visor.ogg', 40, TRUE)
