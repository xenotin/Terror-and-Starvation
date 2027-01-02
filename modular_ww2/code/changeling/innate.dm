// The four powers every changeling starts with.

/datum/action/changeling/absorb_dna
	name = "Absorb DNA"
	desc = "Absorb the DNA of our victim. Requires us to hold them by the neck in an aggressive grab."
	button_icon_state = "absorb_dna"
	dna_cost = CHANGELING_POWER_INNATE
	req_stat = CONSCIOUS
	var/is_absorbing = FALSE

/// The person whose neck we are holding tightly, if any.
/datum/action/changeling/absorb_dna/proc/get_victim(mob/living/user)
	for(var/obj/item/grabbing/grab in user.held_items)
		if(ishuman(grab.grabbed) && grab.grabbed != user && grab.grab_state >= GRAB_AGGRESSIVE && grab.sublimb_grabbed == BODY_ZONE_PRECISE_NECK)
			return grab.grabbed

/datum/action/changeling/absorb_dna/can_sting(mob/living/user, mob/living/victim)
	. = ..()
	if(!.)
		return
	if(is_absorbing)
		user.balloon_alert(user, "already absorbing!")
		return FALSE
	var/mob/living/carbon/human/prey = get_victim(user)
	if(!prey)
		user.balloon_alert(user, "needs an aggressive grab on the neck!")
		return FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	return changeling.can_absorb_dna(prey)

/datum/action/changeling/absorb_dna/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/human/prey = get_victim(user)
	is_absorbing = TRUE
	var/finished = absorb_stages(user, prey)
	is_absorbing = FALSE
	if(!finished)
		if(!QDELETED(user))
			user.balloon_alert(user, "interrupted!")
		return FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	user.visible_message(span_danger("[user] sucks the fluids from [prey]!"), span_notice("We have absorbed [prey]."))
	log_combat(user, prey, "absorbed", addition = "(changeling)", severe = TRUE)
	var/had_soul = prey.mind || prey.last_mind
	if(!had_soul)
		to_chat(user, span_changelingbold("We absorb [prey], but their weak DNA is not enough to satisfy our hunger."))
	if(!changeling.has_profile_with_dna(prey.dna))
		changeling.add_new_profile(prey)
	if(had_soul)
		changeling.true_absorbs++
		changeling.can_respec++
		absorb_memories(user, prey)
	user.set_nutrition(max(user.nutrition, min(user.nutrition + prey.nutrition, NUTRITION_LEVEL_WELL_FED)))
	user.copy_known_languages_from(prey)
	changeling.adjust_chemicals(10)
	if(prey.stat != DEAD)
		prey.death()
	prey.set_blood_volume(0)
	prey.become_husk(CHANGELING_DRAIN)
	prey.regenerate_icons()
	if(prey.client)
		join_changeling_hivemind(prey)
		changeling.give_eject()
	return TRUE

/datum/action/changeling/absorb_dna/proc/absorb_stages(mob/living/user, mob/living/carbon/human/prey)
	for(var/stage in 1 to 3)
		switch(stage)
			if(1)
				to_chat(user, span_notice("This creature is compatible. We must hold still..."))
			if(2)
				user.visible_message(span_warning("[user] extends a proboscis!"), span_notice("We extend a proboscis."))
			if(3)
				user.visible_message(span_danger("[user] stabs [prey] with the proboscis!"), span_notice("We stab [prey] with the proboscis."))
				to_chat(prey, span_userdanger("I feel a sharp stabbing pain!"))
				prey.take_overall_damage(40)
		var/static/list/slurps = list(
			'modular_ww2/sound/changeling/changeling_absorb1.ogg', 'modular_ww2/sound/changeling/changeling_absorb2.ogg', 'modular_ww2/sound/changeling/changeling_absorb3.ogg',
			'modular_ww2/sound/changeling/changeling_absorb4.ogg', 'modular_ww2/sound/changeling/changeling_absorb5.ogg', 'modular_ww2/sound/changeling/changeling_absorb6.ogg',
			'modular_ww2/sound/changeling/changeling_absorb7.ogg')
		for(var/part in 1 to 5) // 15 seconds a stage, heard only while feeding
			if(stage == 3)
				playsound(user, pick(slurps), 80, FALSE)
			if(!do_after(user, 3 SECONDS, target = prey, extra_checks = CALLBACK(src, PROC_REF(still_holding), user, prey)))
				return FALSE
	return !QDELETED(src) && !QDELETED(prey)

/datum/action/changeling/absorb_dna/proc/still_holding(mob/living/user, mob/living/prey)
	return get_victim(user) == prey

/// Antagonist secrets and recent words, to play the part.
/datum/action/changeling/absorb_dna/proc/absorb_memories(mob/living/user, mob/living/carbon/human/prey)
	var/datum/antagonist/changeling/changeling = get_changeling()
	var/datum/mind/prey_mind = prey.mind || prey.last_mind
	for(var/datum/antagonist/role as anything in prey_mind.antag_datums)
		if(!length(role.objectives) && !role.antag_memory)
			continue
		var/list/secrets = list("[prey] was a [role.name]. [role.antag_memory]")
		var/number = 1
		for(var/datum/objective/objective as anything in role.objectives)
			secrets += "Objective #[number++]: [objective.explanation_text]"
		changeling.antag_memory += "[secrets.Join("<br>")]<br>"
		to_chat(user, span_changeling(secrets.Join("<br>")))
	var/list/speech = prey.logging[num2text(LOG_SAY)]
	if(length(speech))
		to_chat(user, span_boldnotice("Some of [prey]'s speech patterns, to better impersonate [prey.p_them()]:"))
		for(var/i in max(1, length(speech) - 7) to length(speech))
			var/list/entry = speech[speech[i]] // the key holds who the player is, so only the words are shown
			if(islist(entry))
				to_chat(user, span_notice("[entry["msg"]]"))

	var/datum/antagonist/changeling/rival = prey_mind.has_antag_datum(/datum/antagonist/changeling)
	if(!rival)
		return
	to_chat(user, span_boldnotice("[prey] was one of us. We have absorbed their power."))
	var/points = round(rival.total_genetic_points / 2)
	changeling.genetic_points += points
	changeling.total_genetic_points += points
	var/chemicals = round(rival.total_chem_storage / 2)
	changeling.total_chem_storage += chemicals
	changeling.adjust_chemicals(chemicals)
	changeling.absorbed_count += rival.absorbed_count
	var/datum/antagonist/fallen_changeling/fallen = new
	fallen.objectives = rival.objectives.Copy()
	prey_mind.remove_antag_datum(/datum/antagonist/changeling)
	prey_mind.add_antag_datum(fallen)

/datum/antagonist/changeling/proc/give_eject()
	for(var/datum/action/changeling/eject/existing in innate_powers)
		return
	var/datum/action/changeling/eject/eject = new(src)
	innate_powers += eject
	eject.on_purchase(owner.current)

/datum/action/changeling/eject
	name = "Eject from Hivemind"
	desc = "Silence someone we absorbed, for good."
	button_icon_state = "hivemind_link"
	any_form = TRUE
	req_stat = DEAD
	ignores_fakedeath = TRUE

/datum/action/changeling/eject/sting_action(mob/living/user, mob/living/victim)
	var/list/members = list()
	for(var/mob/living/member in GLOB.player_list)
		if(HAS_TRAIT_FROM(member, TRAIT_CHANGELING_HIVEMIND, CHANGELING_DRAIN))
			members[member.real_name] = member
	if(!length(members))
		user.balloon_alert(user, "no one to eject!")
		return FALSE
	var/choice = tgui_input_list(user, "Whom do we eject from the hivemind?", "Eject from Hivemind", members)
	var/mob/living/member = members[choice]
	if(QDELETED(member))
		return FALSE
	leave_changeling_hivemind(member)
	return TRUE

// ---------- Transform

/datum/action/changeling/transform
	name = "Transform"
	desc = "We take on the appearance and voice of one we have absorbed. Costs 5 chemicals."
	helptext = "Also grows copies of the clothes they wore, wherever we wear nothing."
	button_icon_state = "transform"
	chemical_cost = 5
	dna_cost = CHANGELING_POWER_INNATE
	req_dna = 1
	req_stat = CONSCIOUS

/datum/action/changeling/transform/sting_action(mob/living/user, mob/living/victim)
	var/datum/antagonist/changeling/changeling = get_changeling()
	var/datum/changeling_profile/chosen = changeling.select_dna(allow_drop = TRUE)
	if(!chosen || QDELETED(src) || user != owner || user.stat != CONSCIOUS)
		return FALSE
	changeling.transform_into(user, chosen)
	return TRUE

// ---------- Reviving Stasis

/datum/action/changeling/fakedeath
	name = "Reviving Stasis"
	desc = "We fall into a stasis, allowing us to regenerate and trick our enemies. Costs 15 chemicals."
	helptext = "Works whether we are alive or dead. After 40 seconds we can revive whenever we like, whole again, even without a head. Only a surgeon who burns us out through the chest can stop it."
	button_icon_state = "fake_death"
	chemical_cost = 15
	dna_cost = CHANGELING_POWER_INNATE
	req_dna = 1
	req_stat = DEAD
	ignores_fakedeath = TRUE
	disabled_by_fire = FALSE
	var/stasis_length = 40 SECONDS
	var/revive_ready = FALSE

/datum/action/changeling/fakedeath/can_sting(mob/living/user, mob/living/victim)
	if(!revive_ready)
		if(HAS_TRAIT_FROM(user, TRAIT_DEATHCOMA, CHANGELING_TRAIT))
			user.balloon_alert(user, "already reviving!")
			return FALSE
		if(user.stat != DEAD)
			if(tgui_alert(user, "Are we sure we wish to fake our own death?", "Feign Death", list("Yes", "No")) != "Yes")
				return FALSE
			if(QDELETED(src) || QDELETED(user) || user != owner || HAS_TRAIT_FROM(user, TRAIT_DEATHCOMA, CHANGELING_TRAIT))
				return FALSE
	return ..()

/datum/action/changeling/fakedeath/sting_action(mob/living/user, mob/living/victim)
	if(revive_ready)
		INVOKE_ASYNC(src, PROC_REF(revive), user)
		return TRUE
	user.fakedeath(CHANGELING_TRAIT)
	// fakedeath() ignores the truly dead
	ADD_TRAIT(user, TRAIT_FAKEDEATH, CHANGELING_TRAIT)
	ADD_TRAIT(user, TRAIT_DEATHCOMA, CHANGELING_TRAIT)
	RegisterSignal(user, COMSIG_LIVING_REVIVE, PROC_REF(on_revived_early), override = TRUE)
	addtimer(CALLBACK(src, PROC_REF(ready_to_revive), user), stasis_length, TIMER_UNIQUE|TIMER_OVERRIDE)
	to_chat(user, span_changeling("We begin our stasis, preparing energy to arise once more. We must stay in our body."))
	return TRUE

/datum/action/changeling/fakedeath/proc/ready_to_revive(mob/living/user)
	if(QDELETED(user) || user != owner || !HAS_TRAIT_FROM(user, TRAIT_DEATHCOMA, CHANGELING_TRAIT))
		return
	revive_ready = TRUE
	chemical_cost = 0
	name = "Revive"
	desc = "We arise once more."
	button_icon_state = "revive"
	build_all_button_icons()
	to_chat(user, span_changelingbold("We are ready to revive."))

/datum/action/changeling/fakedeath/proc/reset()
	revive_ready = FALSE
	chemical_cost = initial(chemical_cost)
	name = initial(name)
	desc = initial(desc)
	button_icon_state = initial(button_icon_state)
	build_all_button_icons()

/// Someone else brought us back before we were done.
/datum/action/changeling/fakedeath/proc/on_revived_early(mob/living/source)
	SIGNAL_HANDLER
	UnregisterSignal(source, COMSIG_LIVING_REVIVE)
	if(!HAS_TRAIT_FROM(source, TRAIT_DEATHCOMA, CHANGELING_TRAIT))
		return
	source.cure_fakedeath(CHANGELING_TRAIT)
	to_chat(source, span_changeling("We exit our stasis early."))
	reset()

/datum/action/changeling/fakedeath/proc/revive(mob/living/user)
	UnregisterSignal(user, COMSIG_LIVING_REVIVE)
	user.cure_fakedeath(CHANGELING_TRAIT)
	reset()
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.mend_body(user)
	if(user.stat == DEAD)
		user.revive(full_heal = FALSE)
	if(user.stat == DEAD)
		to_chat(user, span_changeling("Something keeps our body from rising."))
		return
	user.remove_CC()
	user.set_resting(FALSE)
	to_chat(user, span_changelingbold("We have revived ourselves."))

/// Regrows everything we are missing and closes every wound.
/datum/antagonist/changeling/proc/mend_body(mob/living/carbon/body, full = TRUE)
	if(!iscarbon(body))
		body.fully_heal()
		return
	var/regrown = length(body.get_missing_limbs())
	body.regenerate_limbs()
	for(var/obj/item/bodypart/part as anything in body.bodyparts)
		part.set_rotted(FALSE)
		part.set_skeletonized(FALSE)
		var/obj/item/bodypart/head/head = part
		if(istype(head))
			head.brainkill = FALSE
	for(var/datum/wound/wound as anything in body.get_wounds())
		qdel(wound)
	body.spill_embedded_objects()
	body.cure_husk()
	body.cure_husk(CHANGELING_DRAIN)
	if(body.dna?.species)
		body.dna.species.regenerate_organs(body, null, FALSE) // only what is missing
	for(var/obj/item/organ/organ as anything in body.internal_organs)
		organ.setOrganDamage(0)
	make_brain_decoy(body)
	body.restore_blood()
	if(full)
		body.fully_heal()
	if(!regrown)
		return
	if(ishuman(body))
		current_profile?.restore_features(body)
		var/mob/living/carbon/human/human_body = body
		human_body.regenerate_icons()
	playsound(body, 'modular_ww2/sound/changeling/demon_consume.ogg', 50, TRUE)
	body.visible_message(span_warning("[body]'s missing limbs reform, making a loud, grotesque sound!"), \
		span_userdanger("Our limbs regrow, making a loud, crunchy sound and giving us great pain!"), \
		span_hear("I hear organic matter ripping and tearing!"))
	if(body.stat == CONSCIOUS)
		body.emote("scream")

// ---------- Regenerate

/datum/action/changeling/regenerate
	name = "Regenerate"
	desc = "Allows us to regrow and restore missing external limbs and vital internal organs, as well as removing shrapnel, healing major wounds, and restoring blood volume. Costs 10 chemicals."
	helptext = "Will alert people nearby if any limbs are regenerated. Can be used while unconscious."
	button_icon_state = "regenerate"
	chemical_cost = 10
	dna_cost = CHANGELING_POWER_INNATE
	req_stat = UNCONSCIOUS

/datum/action/changeling/regenerate/sting_action(mob/living/user, mob/living/victim)
	var/datum/antagonist/changeling/changeling = get_changeling()
	to_chat(user, span_notice("I feel an itching, both inside and outside, as our tissues knit and reknit."))
	changeling.mend_body(user, full = FALSE)
	user.updatehealth()
	return TRUE
