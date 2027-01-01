// Guns wear as they are fired, and worn guns jam. Adapted from IS12-Warfare (https://github.com/Project-IS12/IS12-Warfare), AGPL-3.0.
// Racking a jammed gun clears it. Wiping a gun down with a cloth restores its condition.

/obj/item/gun/ballistic/modern
	/// From 0 to 100. Lost by firing, restored by cleaning.
	var/condition = 100
	/// Condition lost with every round fired.
	var/condition_wear = 1
	/// Revolvers and break-action guns have nothing to jam.
	var/can_jam = TRUE
	/// Multiplies the chance to jam.
	var/jam_mult = 1
	/// How long it takes to clear a jam.
	var/jam_clear_time = 2 SECONDS
	/// The gun won't fire until the jam is cleared.
	var/jammed = FALSE
	/// Somebody is already clearing or cleaning it.
	var/being_serviced = FALSE

/obj/item/gun/ballistic/modern/revolver
	can_jam = FALSE

/obj/item/gun/ballistic/modern/action/shotgun
	jam_clear_time = 4 SECONDS

// Machine guns hold too many rounds to wear like a rifle.
/obj/item/gun/ballistic/modern/action/rifle/lewis
	condition_wear = 0.25
	jam_mult = 0.5

/obj/item/gun/ballistic/modern/action/rifle/dp47
	condition_wear = 0.25
	jam_mult = 0.5

/// Percent chance for the next round to jam.
/obj/item/gun/ballistic/modern/proc/get_jam_chance()
	// At 0 condition, then up to 10, up to 20 and so on.
	var/static/list/chances = list(40, 30, 19, 14.5, 11, 8, 5, 3.5, 2.5, 1.5, 1)
	return chances[clamp(CEILING(condition / 10, 1) + 1, 1, length(chances))] * jam_mult

/obj/item/gun/ballistic/modern/proc/get_condition_text()
	switch(condition)
		if(91 to INFINITY)
			return span_info("spotless")
		if(71 to 91)
			return span_info("clean")
		if(51 to 71)
			return span_info("a little dirty")
		if(31 to 51)
			return span_warning("dirty")
		if(11 to 31)
			return span_warning("filthy")
	return span_danger("caked in fouling")

/// Rolls for a jam as the trigger is pulled. TRUE if the gun jammed instead of firing.
/obj/item/gun/ballistic/modern/proc/check_for_jam(mob/living/user)
	if(!can_jam || !chambered?.BB || !prob(get_jam_chance()))
		return FALSE
	jammed = TRUE
	playsound(src, 'modular_ww2/sound/is12/jam.ogg', 60, TRUE)
	user.visible_message(span_warning("[user]'s [name] jams!"), span_userdanger("[src] jams!"))
	return TRUE

/obj/item/gun/ballistic/modern/shoot_with_empty_chamber(mob/living/user)
	if(!jammed)
		return ..()
	to_chat(user, span_danger("[src] is jammed! I need to rack it."))
	playsound(src, 'modular_ww2/sound/is12/jam.ogg', 40, TRUE)

// The finishing shot raises the bullet's damage before it fires, so a jammed gun must be turned away first.
/obj/item/gun/ballistic/modern/handle_suicide(mob/living/carbon/human/user, mob/living/carbon/human/target, params, bypass_timer)
	if(jammed)
		shoot_with_empty_chamber(user)
		return
	return ..()

/obj/item/gun/ballistic/modern/proc/clear_jam(mob/living/user)
	if(!jammed || being_serviced)
		return
	being_serviced = TRUE
	user.visible_message(span_warning("[user] works to clear a jam in [src]."), span_warning("I work to clear the jam in [src]..."))
	if(do_after(user, HAS_TRAIT(user, TRAIT_FUSILIER) ? jam_clear_time / 2 : jam_clear_time, target = src))
		jammed = FALSE
		playsound(src, 'modular_ww2/sound/is12/unjam.ogg', 60, TRUE)
		to_chat(user, span_notice("I clear the jam."))
	being_serviced = FALSE

/// Keeps going until the gun is as clean as this person can get it, or they are interrupted.
/obj/item/gun/ballistic/modern/proc/clean_gun(mob/living/user)
	SEND_SIGNAL(src, COMSIG_COMPONENT_CLEAN_ACT, CLEAN_STRONG)
	if(!can_jam)
		playsound(src, "clothwipe", 100, TRUE)
		user.visible_message(span_notice("[user] wipes down [src]."), span_notice("I wipe down [src]."))
		return
	var/skilled = user.get_skill_level(/datum/skill/combat/firearms) >= SKILL_LEVEL_JOURNEYMAN
	var/best_condition = skilled ? 100 : 70
	if(condition >= best_condition)
		if(condition >= 100)
			to_chat(user, span_notice("[src] is already spotless."))
		else
			to_chat(user, span_notice("This is as clean as I can get [src]. Someone better with firearms could do more."))
		return
	if(being_serviced)
		return
	being_serviced = TRUE
	user.visible_message(span_notice("[user] starts cleaning [src]."), span_notice("I start cleaning [src]..."))
	while(condition < best_condition && do_after(user, skilled ? 2 SECONDS : 4 SECONDS, target = src))
		condition = min(condition + 10, best_condition)
		playsound(src, "clothwipe", 100, TRUE)
	being_serviced = FALSE
	to_chat(user, span_notice("[src] is [get_condition_text()]."))

/obj/item/gun/ballistic/modern/attackby(obj/item/A, mob/user, params)
	if(istype(A, /obj/item/natural/cloth) && isliving(user))
		clean_gun(user)
		return TRUE
	return ..()
