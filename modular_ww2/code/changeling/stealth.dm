// ---------- Chameleon Skin

/datum/action/changeling/chameleon_skin
	name = "Chameleon Skin"
	desc = "Our skin pigmentation rapidly changes to suit our current environment. Costs 10 chemicals."
	helptext = "Allows us to become invisible after a few seconds of standing still. Can be toggled on and off."
	button_icon_state = "chameleon_skin"
	category = "stealth"
	dna_cost = 1
	chemical_cost = 10

/datum/action/changeling/chameleon_skin/sting_action(mob/living/user, mob/living/victim)
	if(user.remove_status_effect(/datum/status_effect/changeling_chameleon))
		to_chat(user, span_notice("Our skin returns to normal."))
	else
		user.apply_status_effect(/datum/status_effect/changeling_chameleon)
		to_chat(user, span_notice("We feel one with our surroundings."))
	return TRUE

/datum/action/changeling/chameleon_skin/Remove(mob/remove_from)
	var/mob/living/body = remove_from
	if(isliving(body))
		body.remove_status_effect(/datum/status_effect/changeling_chameleon)
	return ..()

/datum/status_effect/changeling_chameleon
	id = "changeling_chameleon"
	duration = -1
	alert_type = null

/datum/status_effect/changeling_chameleon/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_MOVABLE_MOVED, PROC_REF(show))
	RegisterSignal(owner, COMSIG_MOB_CLICKON, PROC_REF(on_click))
	show()
	return TRUE

/datum/status_effect/changeling_chameleon/on_remove()
	. = ..()
	UnregisterSignal(owner, list(COMSIG_MOVABLE_MOVED, COMSIG_MOB_CLICKON))
	owner.alpha = 255

/datum/status_effect/changeling_chameleon/tick()
	owner.alpha = max(owner.alpha - 31, 0)

/datum/status_effect/changeling_chameleon/proc/show()
	SIGNAL_HANDLER
	owner.alpha = 204

/// Touching or hitting something next to us gives us away.
/datum/status_effect/changeling_chameleon/proc/on_click(mob/living/source, atom/clicked, params)
	SIGNAL_HANDLER
	var/list/modifiers = params2list(params)
	if(!modifiers["shift"] && source.Adjacent(clicked))
		show()

// ---------- Darkness Adaptation

/datum/action/changeling/darkness_adaptation
	name = "Darkness Adaptation"
	desc = "Our skin pigmentation and eyes rapidly change to suit the darkness. Costs 15 chemicals to enable. Slows down chemical regeneration by 15% while active."
	helptext = "Allows us to darken and change the translucency of our pigmentation, and adapt our eyes to see in dark conditions. The translucent effect works best in dark environments and garments. Can be toggled on and off."
	button_icon_state = "darkness_adaptation"
	category = "stealth"
	dna_cost = 2
	chemical_cost = 15
	var/recharge_slowdown = 0.15

/datum/action/changeling/darkness_adaptation/try_to_sting(mob/living/user, mob/living/victim)
	if(disable(user)) // turning it off is free
		return
	return ..()

/datum/action/changeling/darkness_adaptation/sting_action(mob/living/user, mob/living/victim)
	if(!user.apply_status_effect(/datum/status_effect/changeling_darkness))
		return FALSE
	active = TRUE
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.chem_recharge_slowdown += recharge_slowdown
	user.visible_message(span_warning("[user]'s skin suddenly starts shifting and shimmering!"), span_notice("We shift our skin to adapt to the darkness."))
	return TRUE

/datum/action/changeling/darkness_adaptation/proc/disable(mob/living/user)
	if(!active)
		return FALSE
	active = FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(changeling)
		changeling.chem_recharge_slowdown -= recharge_slowdown
	if(isliving(user))
		user.remove_status_effect(/datum/status_effect/changeling_darkness)
		user.visible_message(span_warning("[user]'s skin goes from shimmering to normal."), span_notice("We stop adapting our skin to the darkness."))
	return TRUE

/datum/action/changeling/darkness_adaptation/Remove(mob/remove_from)
	disable(remove_from)
	return ..()

/datum/status_effect/changeling_darkness
	id = "changeling_darkness"
	duration = -1
	tick_interval = 0.6 SECONDS
	alert_type = null
	var/last_alpha = 255
	var/darkened = FALSE

/datum/status_effect/changeling_darkness/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_DARKVISION, id)
	owner.update_sight()
	RegisterSignal(owner, COMSIG_MOVABLE_MOVED, PROC_REF(update_skin))
	update_skin()
	return TRUE

/datum/status_effect/changeling_darkness/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_MOVABLE_MOVED)
	REMOVE_TRAIT(owner, TRAIT_DARKVISION, id)
	owner.update_sight()
	animate(owner, alpha = 255, time = 1 SECONDS)
	if(darkened)
		owner.remove_atom_colour(TEMPORARY_COLOUR_PRIORITY, "#454545")

/datum/status_effect/changeling_darkness/tick()
	update_skin()

/datum/status_effect/changeling_darkness/proc/update_skin()
	SIGNAL_HANDLER
	var/turf/spot = get_turf(owner)
	var/light = spot ? spot.get_lumcount() : 1
	var/new_alpha = clamp(65 + (light - 0.2) * 255, 65, 255)
	if(new_alpha == last_alpha)
		return
	last_alpha = new_alpha
	animate(owner, alpha = new_alpha, time = 0.5 SECONDS)
	var/should_darken = new_alpha <= 70
	if(should_darken == darkened)
		return
	darkened = should_darken
	if(darkened)
		owner.add_atom_colour("#454545", TEMPORARY_COLOUR_PRIORITY)
	else
		owner.remove_atom_colour(TEMPORARY_COLOUR_PRIORITY, "#454545")

// ---------- Mimic Voice

/datum/action/changeling/mimicvoice
	name = "Mimic Voice"
	desc = "We shape our vocal glands to sound like a desired voice. Maintaining this power slows chemical production."
	helptext = "Will turn our voice into the name that we enter, even with our face covered. We must constantly expend chemicals to maintain our form like this."
	button_icon_state = "mimic_voice"
	category = "stealth"
	dna_cost = 1

/datum/action/changeling/mimicvoice/try_to_sting(mob/living/user, mob/living/victim)
	if(stop_mimicking(user))
		return
	return ..()

/datum/action/changeling/mimicvoice/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/human/speaker = user
	var/voice = reject_bad_name(stripped_input(speaker, "Enter a name to mimic.", "Mimic Voice", max_length = MAX_NAME_LEN))
	if(!voice || active || QDELETED(src) || speaker != owner)
		return FALSE
	active = TRUE
	speaker.special_voice = voice
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.chem_recharge_slowdown += 0.25
	to_chat(speaker, span_notice("We shape our glands to take the voice of <b>[voice]</b>. This will slow down regenerating chemicals while active."))
	return TRUE

/datum/action/changeling/mimicvoice/proc/stop_mimicking(mob/living/user)
	if(!active)
		return FALSE
	active = FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(changeling)
		changeling.chem_recharge_slowdown -= 0.25
	var/mob/living/carbon/human/speaker = user
	if(istype(speaker))
		speaker.special_voice = ""
		to_chat(speaker, span_notice("We return our vocal glands to their original position."))
	return TRUE

/datum/action/changeling/mimicvoice/Remove(mob/remove_from)
	stop_mimicking(remove_from)
	return ..()

/// A mimicked voice is heard under its own name instead of "Unknown Woman".
/mob/living/carbon/human/get_alt_name(force = FALSE)
	if(special_voice && !force)
		return
	return ..()

// ---------- Lesser Form

/datum/action/changeling/lesserform
	name = "Lesser Form"
	desc = "We debase ourselves and become lesser. We become a small rous. Costs 5 chemicals."
	helptext = "The transformation greatly reduces our size, allowing us to slip out of bonds and through gaps. We choose a shape when we change back. If the rous dies, so do we."
	button_icon_state = "lesser_form"
	category = "stealth"
	chemical_cost = 5
	dna_cost = 1
	any_form = TRUE
	req_stat = CONSCIOUS
	/// Tells the shapeshift what happens when the rous dies.
	var/obj/effect/proc_holder/spell/targeted/shapeshift/changeling/rules

/datum/action/changeling/lesserform/Destroy()
	QDEL_NULL(rules)
	return ..()

/datum/action/changeling/lesserform/on_purchase(mob/user)
	. = ..()
	var/small = !!(locate(/obj/shapeshift_holder) in user)
	name = small ? "Human Form" : initial(name)
	desc = small ? "We change back into a human. Costs 5 chemicals." : initial(desc)
	button_icon_state = small ? "human_form" : initial(button_icon_state)
	build_all_button_icons()

/datum/action/changeling/lesserform/sting_action(mob/living/user, mob/living/victim)
	var/datum/antagonist/changeling/changeling = get_changeling()
	var/obj/shapeshift_holder/shape_holder = locate() in user
	if(shape_holder)
		var/datum/changeling_profile/shape = length(changeling.stored_profiles) > 1 ? changeling.select_dna() : changeling.current_profile
		if(!shape || QDELETED(shape_holder) || user != owner || !isturf(user.loc))
			return FALSE
		shape_holder.restore()
		if(ishuman(owner))
			changeling.transform_into(owner, shape)
			on_purchase(owner)
		return TRUE
	var/mob/living/carbon/human/body = user
	if(!istype(body) || !isturf(body.loc))
		user.balloon_alert(user, "wrong shape!")
		return FALSE
	to_chat(body, span_warning("Our genes cry out!"))
	body.uncuff()
	if(body.pulledby)
		body.pulledby.stop_pulling()
	body.buckled?.unbuckle_mob(body, TRUE)
	if(!rules)
		rules = new
	var/mob/living/simple_animal/hostile/retaliate/smallrat/witch_shifted/rous = new(body.loc)
	new /obj/shapeshift_holder(rous, rules, body)
	on_purchase(rous)
	return TRUE

/obj/effect/proc_holder/spell/targeted/shapeshift/changeling
	name = "Lesser Form"
	convert_damage = FALSE
	revert_on_death = TRUE
	die_with_shapeshifted_form = TRUE
	do_gib = FALSE
