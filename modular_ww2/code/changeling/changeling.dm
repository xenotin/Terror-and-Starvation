/datum/antagonist/changeling
	name = "Changeling"
	roundend_category = "changelings"
	antagpanel_category = "Changeling"
	job_rank = ROLE_CHANGELING
	replace_banned = FALSE
	rogue_enabled = TRUE
	confess_lines = list(
		"THIS FACE IS NOT MINE!",
		"WE ARE MANY!",
		"WE HAVE WORN SO MANY OF YOU!",
	)
	briefing_title = "Changeling"
	briefing_flavour = "We are not one of them. We only look like one of them."
	briefing_explanation = "Open the Cellular Emporium to spend genetic points on powers. Take hold of someone's neck with an aggressive grab and use Absorb DNA to steal their shape, their memories, and the right to readapt. Transform wears any shape we have taken. If we die, we use Reviving Stasis and wait: we must not leave our body. Start a message with :g to speak to other changelings."

	/// Every shape we can take, oldest first.
	var/list/stored_profiles = list()
	/// Who we were in the beginning.
	var/datum/changeling_profile/first_profile
	var/datum/changeling_profile/current_profile
	/// How many shapes we can hold.
	var/dna_max = 6
	/// Shapes gained in total, stings included.
	var/absorbed_count = 0
	/// Shapes gained by absorbing people who had a soul.
	var/true_absorbs = 0

	var/chem_charges = 20
	var/total_chem_storage = 75
	/// Chemicals per second.
	var/chem_recharge_rate = 1
	var/chem_recharge_slowdown = 0

	/// Spent in the Cellular Emporium.
	var/genetic_points = 10
	var/total_genetic_points = 10
	/// How many times we can take our purchases back.
	var/can_respec = 0

	/// What other changelings call us.
	var/changelingID = "Changeling"
	var/sting_range = 2
	var/datum/action/changeling/sting/chosen_sting

	var/list/innate_powers = list()
	/// Bought powers, by path.
	var/list/purchased_powers = list()
	var/datum/cellular_emporium/cellular_emporium
	var/datum/action/cellular_emporium/emporium_action
	var/give_objectives = TRUE
	/// Our stats, carried from body to body.
	var/list/saved_stats

	var/atom/movable/screen/changeling/chems/chem_display
	var/atom/movable/screen/changeling/sting/sting_display

	/// Every power that exists, apart from the abstract ones.
	var/static/list/all_powers

/datum/antagonist/changeling/New()
	. = ..()
	if(!all_powers)
		all_powers = list()
		for(var/datum/action/changeling/power as anything in subtypesof(/datum/action/changeling))
			if(initial(power.dna_cost) != CHANGELING_POWER_UNOBTAINABLE)
				all_powers += power

/datum/antagonist/changeling/Destroy()
	STOP_PROCESSING(SSprocessing, src)
	chosen_sting = null
	QDEL_LIST(innate_powers)
	QDEL_LIST_ASSOC_VAL(purchased_powers)
	QDEL_NULL(emporium_action)
	QDEL_NULL(cellular_emporium)
	QDEL_NULL(chem_display)
	QDEL_NULL(sting_display)
	first_profile = null
	current_profile = null
	QDEL_LIST(stored_profiles)
	return ..()

/datum/antagonist/changeling/on_gain()
	var/static/list/possible_ids = list("Alpha", "Beta", "Gamma", "Delta", "Epsilon", "Zeta", "Eta", "Theta", "Iota", "Kappa", "Lambda", "Mu", "Nu", "Xi", "Omicron", "Pi", "Rho", "Sigma", "Tau", "Upsilon", "Phi", "Chi", "Psi", "Omega")
	changelingID = "Changeling [length(possible_ids) ? pick_n_take(possible_ids) : rand(1, 999)]"
	owner.special_role = name
	cellular_emporium = new(src)
	emporium_action = new(cellular_emporium)
	chem_display = new
	sting_display = new
	for(var/datum/action/changeling/power as anything in all_powers)
		if(initial(power.dna_cost) == CHANGELING_POWER_INNATE)
			innate_powers += new power(src)
	if(ishuman(owner.current))
		add_new_profile(owner.current)
	if(give_objectives)
		forge_objectives()
	START_PROCESSING(SSprocessing, src)
	. = ..()
	greet()

/datum/antagonist/changeling/greet()
	owner.current.playsound_local(get_turf(owner.current), 'modular_ww2/sound/changeling/ling_alert.ogg', 80, FALSE, pressure_affected = FALSE)
	to_chat(owner.current, span_changelingbold("We are [changelingID], a changeling. We have taken the shape of [owner.current.real_name]."))
	to_chat(owner.current, span_changeling(briefing_explanation))
	owner.announce_objectives()
	return ..()

/datum/antagonist/changeling/farewell()
	to_chat(owner.current, span_userdanger("I grow weak. My powers are gone, and I am stuck in this shape!"))

/datum/antagonist/changeling/on_removal()
	STOP_PROCESSING(SSprocessing, src)
	chosen_sting?.unset_sting(owner?.current)
	var/mob/living/body = owner?.current
	var/obj/item/organ/brain/brain = body?.getorganslot(ORGAN_SLOT_BRAIN)
	if(brain)
		brain.decoy_override = initial(brain.decoy_override)
		brain.organ_flags |= ORGAN_VITAL
	if(owner)
		owner.special_role = null
	return ..()

/datum/antagonist/changeling/apply_innate_effects(mob/living/mob_override)
	var/mob/living/body = mob_override || owner.current
	if(!isliving(body))
		return
	ADD_TRAIT(body, TRAIT_CHANGELING_HIVEMIND, CHANGELING_TRAIT)
	ADD_TRAIT(body, TRAIT_ZOMBIE_IMMUNE, CHANGELING_TRAIT)
	RegisterSignal(body, COMSIG_MOB_CLICKON, PROC_REF(on_click))
	emporium_action?.Grant(body)
	for(var/datum/action/changeling/power as anything in get_powers())
		power.on_purchase(body)
	make_brain_decoy(body)

/datum/antagonist/changeling/remove_innate_effects(mob/living/mob_override)
	var/mob/living/body = mob_override || owner?.current
	if(!isliving(body))
		return
	chosen_sting?.unset_sting(body)
	REMOVE_TRAIT(body, TRAIT_CHANGELING_HIVEMIND, CHANGELING_TRAIT)
	REMOVE_TRAIT(body, TRAIT_ZOMBIE_IMMUNE, CHANGELING_TRAIT)
	UnregisterSignal(body, COMSIG_MOB_CLICKON)
	if(body.client)
		body.client.screen -= chem_display
		body.client.screen -= sting_display
	for(var/datum/action/changeling/power as anything in get_powers())
		if(power.owner == body)
			power.Remove(body)
	if(emporium_action?.owner == body)
		emporium_action.Remove(body)

/datum/antagonist/changeling/proc/get_powers()
	. = innate_powers.Copy()
	for(var/path in purchased_powers)
		. += purchased_powers[path]

/// Our mind is spread through our whole body, so losing the head does not put it in a brain.
/datum/antagonist/changeling/proc/make_brain_decoy(mob/living/body)
	var/obj/item/organ/brain/brain = body?.getorganslot(ORGAN_SLOT_BRAIN)
	if(brain)
		brain.decoy_override = TRUE
		brain.organ_flags &= ~ORGAN_VITAL

// ---------- Chemicals

/datum/antagonist/changeling/process()
	var/mob/living/body = owner?.current
	if(!isliving(body))
		return
	if(body.stat == DEAD) // the dead only fill up halfway
		if(chem_charges < total_chem_storage * 0.5)
			adjust_chemicals(chem_recharge_rate - chem_recharge_slowdown, total_chem_storage * 0.5)
	else if(body.on_fire)
		adjust_chemicals(chem_recharge_rate - 0.75)
	else
		adjust_chemicals(chem_recharge_rate - chem_recharge_slowdown)
	if(body.client)
		body.client.screen |= chem_display
		body.client.screen |= sting_display

/datum/antagonist/changeling/proc/adjust_chemicals(amount, cap = total_chem_storage)
	chem_charges = clamp(chem_charges + amount, 0, cap)
	chem_display?.show_amount(chem_charges, total_chem_storage)

// ---------- Buying powers

/datum/antagonist/changeling/proc/purchase_power(datum/action/changeling/power_path)
	var/mob/living/body = owner.current
	if(!(power_path in all_powers) || initial(power_path.dna_cost) < 0)
		return FALSE
	if(purchased_powers[power_path])
		to_chat(body, span_warning("We have already evolved this ability!"))
		return FALSE
	if(genetic_points < initial(power_path.dna_cost))
		to_chat(body, span_warning("We have reached our capacity for abilities!"))
		return FALSE
	if(absorbed_count < initial(power_path.req_dna))
		to_chat(body, span_warning("We lack the DNA to evolve this ability!"))
		return FALSE
	if(true_absorbs < initial(power_path.req_absorbs))
		to_chat(body, span_warning("We lack the absorbed DNA to evolve this ability!"))
		return FALSE
	if(HAS_TRAIT(body, TRAIT_DEATHCOMA) || body.stat == DEAD)
		to_chat(body, span_warning("We lack the energy to evolve new abilities right now!"))
		return FALSE
	genetic_points -= initial(power_path.dna_cost)
	give_power(power_path)
	return TRUE

/datum/antagonist/changeling/proc/give_power(power_path)
	if(purchased_powers[power_path])
		return
	var/datum/action/changeling/power = new power_path(src)
	purchased_powers[power_path] = power
	power.on_purchase(owner.current)
	log_game("[key_name(owner)] evolved the changeling power [power.name]")

/// Takes every purchase back and refunds it. Costs one absorption.
/datum/antagonist/changeling/proc/readapt()
	var/mob/living/body = owner.current
	if(!ishuman(body))
		to_chat(body, span_warning("We can't remove our evolutions in this form!"))
		return FALSE
	if(HAS_TRAIT(body, TRAIT_DEATHCOMA) || body.stat == DEAD)
		to_chat(body, span_warning("We are too busy reforming ourselves to readapt right now!"))
		return FALSE
	if(can_respec < 1)
		to_chat(body, span_warning("We must absorb someone before we can readapt!"))
		return FALSE
	can_respec--
	chosen_sting?.unset_sting(body)
	QDEL_LIST_ASSOC_VAL(purchased_powers)
	purchased_powers = list()
	genetic_points = total_genetic_points
	to_chat(body, span_notice("We have removed our evolutions from this form, and are now ready to readapt."))
	return TRUE

// ---------- Stored shapes

/// Whether we can take target's shape. Tells us why not, unless verbose is FALSE.
/datum/antagonist/changeling/proc/can_absorb_dna(mob/living/carbon/human/target, verbose = TRUE)
	var/problem
	if(!ishuman(target) || !target.dna || target.is_shapeshift_shell() || (NOBLOOD in target.dna.species.species_traits))
		problem = "[target] is not compatible with our biology."
	else if(has_profile_with_dna(target.dna))
		problem = "We already have this DNA in storage!"
	else if(HAS_TRAIT(target, TRAIT_HUSK))
		problem = "[target]'s body is ruined beyond usability!"
	else
		var/obj/item/bodypart/head/head = target.get_bodypart(BODY_ZONE_HEAD)
		if(!head || head.skeletonized || head.rotted)
			problem = "[target]'s body is ruined beyond usability!"
	if(!problem)
		return TRUE
	if(verbose)
		to_chat(owner.current, span_warning(problem))
	return FALSE

/datum/antagonist/changeling/proc/has_profile_with_dna(datum/dna/searched)
	for(var/datum/changeling_profile/profile as anything in stored_profiles)
		if(profile.dna.unique_enzymes == searched.unique_enzymes && profile.dna.real_name == searched.real_name)
			return TRUE
	return FALSE

/datum/antagonist/changeling/proc/add_new_profile(mob/living/carbon/human/target)
	var/datum/changeling_profile/profile = new(target)
	if(!first_profile) // never forgotten
		first_profile = profile
		current_profile = profile
	else if(length(stored_profiles) > dna_max)
		for(var/datum/changeling_profile/oldest as anything in stored_profiles)
			if(oldest == first_profile || oldest == current_profile)
				continue
			stored_profiles -= oldest
			qdel(oldest)
			break
	stored_profiles += profile
	absorbed_count++
	return profile

/// Asks which stored shape to use. Returns a profile, or null.
/datum/antagonist/changeling/proc/select_dna(allow_drop = FALSE)
	var/mob/living/body = owner.current
	var/list/choices = list()
	if(allow_drop)
		choices["Drop Flesh Disguise"] = image(CHANGELING_ACTION_ICON, "human_form")
	var/list/by_name = list()
	for(var/datum/changeling_profile/profile as anything in stored_profiles)
		choices[profile.name] = profile.snapshot
		by_name[profile.name] = profile
	var/choice = show_radial_menu(body, body, choices, radius = 40, custom_check = CALLBACK(src, PROC_REF(check_menu), body), tooltips = TRUE)
	if(!choice)
		return
	if(choice == "Drop Flesh Disguise")
		drop_flesh_disguise(body)
		return
	return by_name[choice]

/datum/antagonist/changeling/proc/check_menu(mob/living/body)
	return !QDELETED(src) && !QDELETED(body) && owner?.current == body

/datum/antagonist/changeling/proc/transform_into(mob/living/carbon/human/body, datum/changeling_profile/profile)
	profile.apply_body(body)
	profile.apply_flesh_clothes(body)
	current_profile = profile
	make_brain_decoy(body)

/datum/antagonist/changeling/proc/drop_flesh_disguise(mob/living/body)
	for(var/obj/item/worn as anything in body.get_equipped_items(TRUE))
		if(HAS_TRAIT(worn, TRAIT_CHANGELING_FLESH))
			qdel(worn)

// ---------- Stings are aimed with a middle click or an alt click

/datum/antagonist/changeling/proc/on_click(mob/living/source, atom/clicked, params)
	SIGNAL_HANDLER
	if(!chosen_sting || !isliving(clicked) || clicked == source || source.stat != CONSCIOUS)
		return
	var/list/modifiers = params2list(params)
	if(!modifiers["middle"] && !(modifiers["alt"] && modifiers["left"]))
		return
	if(get_dist(source, clicked) > sting_range)
		return
	INVOKE_ASYNC(chosen_sting, TYPE_PROC_REF(/datum/action/changeling, try_to_sting), source, clicked)
	return COMSIG_MOB_CANCEL_CLICKON

// ---------- Objectives and the end of the round

/datum/antagonist/changeling/proc/add_objective(objective_type)
	var/datum/objective/objective = new objective_type
	objective.owner = owner
	objectives += objective
	return objective

/datum/antagonist/changeling/proc/forge_objectives()
	var/other_changelings = FALSE
	for(var/datum/antagonist/changeling/other in GLOB.antagonists)
		if(other != src && other.owner)
			other_changelings = TRUE
			break
	switch(other_changelings ? rand(1, 3) : 1)
		if(1)
			var/datum/objective/changeling_absorb/absorb = add_objective(/datum/objective/changeling_absorb)
			absorb.gen_amount_goal(6, 8)
		if(2)
			add_objective(/datum/objective/changeling_absorb_most)
		if(3)
			add_objective(/datum/objective/changeling_absorb_changeling)
	if(prob(70))
		var/datum/objective/assassinate/kill = add_objective(/datum/objective/assassinate)
		kill.find_target()
		if(!kill.target)
			objectives -= kill
			qdel(kill)
	add_objective(/datum/objective/survive)

/datum/antagonist/changeling/roundend_report()
	var/list/report = list(printplayer(owner), "<b>Changeling ID:</b> [changelingID].", "<b>Genomes extracted:</b> [absorbed_count]", " ")
	var/won = TRUE
	if(length(objectives))
		report += printobjectives(objectives)
		for(var/datum/objective/objective as anything in objectives)
			if(!objective.check_completion())
				won = FALSE
	report += won ? span_greentextbig("The changeling was successful!") : span_redtextbig("The changeling has failed!")
	return report.Join("<br>")

/datum/antagonist/changeling/get_admin_commands()
	. = ..()
	.["Transform to initial appearance."] = CALLBACK(src, PROC_REF(admin_restore_appearance))

/datum/antagonist/changeling/proc/admin_restore_appearance(mob/admin)
	if(ishuman(owner.current) && first_profile)
		transform_into(owner.current, first_profile)

/datum/objective/changeling_absorb
	name = "absorb"
	explanation_text = "Extract compatible genomes."

/datum/objective/changeling_absorb/proc/gen_amount_goal(low = 4, high = 6)
	var/available = 1
	for(var/mob/living/carbon/human/person in GLOB.player_list)
		if(person.mind && person.mind != owner)
			available++
	target_amount = min(rand(low, high), available)
	explanation_text = "Extract [target_amount] compatible genome\s, counting our own."

/datum/objective/changeling_absorb/check_completion()
	var/datum/antagonist/changeling/changeling = owner?.has_antag_datum(/datum/antagonist/changeling)
	return changeling && changeling.absorbed_count >= target_amount

/datum/objective/changeling_absorb_most
	name = "absorb most"
	explanation_text = "Extract more compatible genomes than any other changeling."

/datum/objective/changeling_absorb_most/check_completion()
	var/datum/antagonist/changeling/changeling = owner?.has_antag_datum(/datum/antagonist/changeling)
	if(!changeling)
		return FALSE
	for(var/datum/antagonist/changeling/other in GLOB.antagonists)
		if(other != changeling && other.owner && other.absorbed_count >= changeling.absorbed_count)
			return FALSE
	return TRUE

/datum/objective/changeling_absorb_changeling
	name = "absorb changeling"
	explanation_text = "Absorb another changeling."

/datum/objective/changeling_absorb_changeling/check_completion()
	var/datum/antagonist/changeling/changeling = owner?.has_antag_datum(/datum/antagonist/changeling)
	return changeling && changeling.total_genetic_points > initial(changeling.total_genetic_points)

/// A changeling that was absorbed by another.
/datum/antagonist/fallen_changeling
	name = "Fallen Changeling"
	roundend_category = "changelings"
	antagpanel_category = "Changeling"
	show_in_antagpanel = FALSE

// ---------- The chemical and sting displays

/atom/movable/screen/changeling
	icon = 'modular_ww2/icons/changeling/hud.dmi'
	plane = HUD_PLANE
	layer = HUD_LAYER

/atom/movable/screen/changeling/chems
	name = "chemical storage"
	desc = "How many chemicals we have."
	icon_state = "power_display"
	screen_loc = "CENTER-7:6,CENTER+1:0"
	maptext_width = 32
	maptext_height = 32

/atom/movable/screen/changeling/chems/proc/show_amount(amount, maximum)
	maptext = "<div align='center' valign='middle'><font color='#dd66dd'>[round(amount)]</font></div>"
	desc = "We have [round(amount)] of [maximum] chemicals."

/atom/movable/screen/changeling/chems/Click(location, control, params)
	to_chat(usr, span_changeling(desc))

/atom/movable/screen/changeling/sting
	name = "current sting"
	icon_state = null
	screen_loc = "CENTER-7:6,CENTER:0"

/atom/movable/screen/changeling/sting/Click(location, control, params)
	var/datum/antagonist/changeling/changeling = IS_CHANGELING(usr)
	changeling?.chosen_sting?.unset_sting(usr)

// ---------- The hivemind, spoken to with :g

/datum/saymode/changeling
	key = MODE_KEY_CHANGELING
	mode = MODE_CHANGELING

/datum/saymode/changeling/handle_message(mob/living/user, message, datum/language/language)
	changeling_hivemind_say(user, message)
	return FALSE

/// Anyone else who starts a sentence with .g or :g is simply talking.
/mob/living/get_key(message)
	. = ..()
	if(. == MODE_KEY_CHANGELING && !HAS_TRAIT(src, TRAIT_CHANGELING_HIVEMIND))
		return null

/mob/living/get_message_mode(message)
	if(HAS_TRAIT(src, TRAIT_CHANGELING_HIVEMIND) && get_key(message) == MODE_KEY_CHANGELING)
		return MODE_CHANGELING
	return ..()

/proc/changeling_hivemind_say(mob/living/user, message)
	if(!message)
		return
	var/datum/antagonist/changeling/changeling = IS_CHANGELING(user)
	var/speaker = changeling ? changeling.changelingID : user.real_name
	user.log_talk(message, LOG_SAY, tag = "changeling hivemind, [speaker]")
	var/rendered = span_changeling("<b>[speaker]:</b> [message]")
	for(var/mob/listener as anything in GLOB.player_list)
		if(HAS_TRAIT(listener, TRAIT_CHANGELING_HIVEMIND))
			to_chat(listener, rendered)
		else if(isobserver(listener) && listener.client?.holder)
			to_chat(listener, "[FOLLOW_LINK(listener, user)] [rendered]")

/// Absorbed people can still speak to the changelings for as long as they stay in their dead body.
/datum/action/changeling_speak
	name = "Speak to the Hivemind"
	desc = "I was absorbed, and my thoughts drift among the changelings. They hear me, and I hear them. Leaving my body ends this."
	button_icon = CHANGELING_ACTION_ICON
	button_icon_state = "hivemind_channel"
	background_icon = CHANGELING_ACTION_ICON
	background_icon_state = "bg_changeling"

/datum/action/changeling_speak/Trigger(trigger_flags)
	. = ..()
	if(!.)
		return
	var/mob/living/speaker = owner
	var/message = stripped_input(speaker, "What do I tell the hivemind?", "Hivemind")
	if(message && !QDELETED(src) && owner == speaker)
		changeling_hivemind_say(speaker, message)

/proc/join_changeling_hivemind(mob/living/victim)
	ADD_TRAIT(victim, TRAIT_CHANGELING_HIVEMIND, CHANGELING_DRAIN)
	var/datum/action/changeling_speak/speak = new(victim)
	speak.Grant(victim)
	to_chat(victim, span_changelingbold("You were absorbed by the changeling, and are now part of its hivemind. You can speak to it while you stay in your body."))
	changeling_hivemind_say(victim, "...")

/proc/leave_changeling_hivemind(mob/living/victim)
	REMOVE_TRAIT(victim, TRAIT_CHANGELING_HIVEMIND, CHANGELING_DRAIN)
	for(var/datum/action/changeling_speak/speak in victim.actions)
		qdel(speak)
	to_chat(victim, span_userdanger("You have been ejected from the changeling hivemind!"))
