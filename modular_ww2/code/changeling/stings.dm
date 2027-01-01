// Stings are readied with their button, then aimed with a middle click or an alt click.

/datum/action/changeling/sting
	name = "Tiny Prick"
	desc = "Stabby stabby."
	category = "stings"
	req_stat = CONSCIOUS

/datum/action/changeling/sting/Trigger(trigger_flags)
	if(!IsAvailable())
		return
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(!changeling || changeling.owner?.current != owner)
		return
	if(changeling.chosen_sting == src)
		unset_sting(owner)
	else
		set_sting(owner)

/datum/action/changeling/sting/proc/set_sting(mob/user)
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.chosen_sting = src
	changeling.sting_display.icon_state = button_icon_state
	to_chat(user, span_notice("We prepare our sting. Middle click or alt click someone within [changeling.sting_range] paces to sting them."))

/datum/action/changeling/sting/proc/unset_sting(mob/user)
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(!changeling)
		return
	changeling.chosen_sting = null
	changeling.sting_display?.icon_state = null
	if(user)
		to_chat(user, span_warning("We retract our sting, we can't sting anyone for now."))

/datum/action/changeling/sting/Remove(mob/remove_from)
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(changeling?.chosen_sting == src)
		unset_sting(remove_from)
	return ..()

/datum/action/changeling/sting/can_sting(mob/living/user, mob/living/victim)
	. = ..()
	if(!.)
		return
	if(!iscarbon(victim) || !isturf(user.loc) || !isturf(victim.loc))
		return FALSE
	if(!reaches(user, victim))
		user.balloon_alert(user, "something is in the way!")
		return FALSE
	if(IS_CHANGELING(victim)) // wasted on our own kind
		to_chat(victim, span_warning("I feel a tiny prick."))
		sting_feedback(user, victim)
		var/datum/antagonist/changeling/changeling = get_changeling()
		changeling.adjust_chemicals(-chemical_cost)
		return FALSE

/datum/action/changeling/sting/proc/reaches(mob/living/user, mob/living/victim)
	if(!(victim in view(7, user)))
		return FALSE
	for(var/turf/step_turf as anything in getline(get_turf(user), get_turf(victim)))
		if(step_turf.density)
			return FALSE
		for(var/obj/structure/obstacle in step_turf)
			if(obstacle.density && !(obstacle.pass_flags & PASSTABLE) && !obstacle.climbable)
				return FALSE
	return TRUE

/datum/action/changeling/sting/sting_feedback(mob/living/user, mob/living/victim)
	to_chat(user, span_notice("We stealthily sting [victim]."))

/datum/action/changeling/sting/transformation
	name = "Transformation Sting"
	desc = "We silently sting a person, injecting a retrovirus that forces them to transform. Costs 33 chemicals."
	helptext = "They take the shape we choose for 8 minutes, not counting any time they spend dead. Gives no warning to them or to others."
	button_icon_state = "transformation_sting"
	chemical_cost = 33
	dna_cost = 2
	var/datum/changeling_profile/selected

/datum/action/changeling/sting/transformation/set_sting(mob/user)
	var/datum/antagonist/changeling/changeling = get_changeling()
	var/datum/changeling_profile/choice = changeling.select_dna()
	if(!choice || QDELETED(src) || owner != user)
		return
	selected = choice
	return ..()

/datum/action/changeling/sting/transformation/can_sting(mob/living/user, mob/living/victim)
	. = ..()
	if(!.)
		return
	if(QDELETED(selected))
		selected = null
		unset_sting(user)
		return FALSE
	var/mob/living/carbon/human/human_victim = victim
	if(!ishuman(victim) || !human_victim.dna || human_victim.is_shapeshift_shell() || HAS_TRAIT(victim, TRAIT_HUSK))
		user.balloon_alert(user, "incompatible DNA!")
		return FALSE
	if(victim.has_status_effect(/datum/status_effect/changeling_transformation))
		user.balloon_alert(user, "already transformed!")
		return FALSE

/datum/action/changeling/sting/transformation/sting_action(mob/living/user, mob/living/victim)
	if(!victim.apply_status_effect(/datum/status_effect/changeling_transformation, selected))
		return FALSE
	log_combat(user, victim, "stung", "transformation sting", "new identity is [selected.name]")
	return TRUE

/datum/status_effect/changeling_transformation
	id = "changeling_transformation"
	duration = 8 MINUTES
	alert_type = null
	var/datum/changeling_profile/original

/datum/status_effect/changeling_transformation/on_creation(mob/living/new_owner, datum/changeling_profile/shape)
	if(!ishuman(new_owner) || !shape)
		qdel(src)
		return FALSE
	original = new(new_owner)
	shape.apply_body(new_owner)
	return ..()

/datum/status_effect/changeling_transformation/tick()
	if(owner.stat == DEAD) // the retrovirus sleeps while its host is dead
		duration += 1 SECONDS

/datum/status_effect/changeling_transformation/on_remove()
	if(!QDELETED(owner))
		original?.apply_body(owner)
		to_chat(owner, span_warning("My skin crawls, and I am myself again!"))
	QDEL_NULL(original)

/datum/action/changeling/sting/false_armblade
	name = "False Armblade Sting"
	desc = "We silently sting a person, injecting a retrovirus that mutates their arm to temporarily appear as an armblade. Costs 20 chemicals."
	helptext = "The victim will form an armblade much like a changeling would, except the armblade is dull and useless. Lasts one minute."
	button_icon_state = "false_armblade_sting"
	chemical_cost = 20
	dna_cost = 1

/datum/action/changeling/sting/false_armblade/sting_action(mob/living/user, mob/living/victim)
	var/obj/item/held = victim.get_active_held_item()
	if(held && !victim.dropItemToGround(held))
		to_chat(user, span_warning("[held] is stuck to [victim.p_their()] hand, we cannot grow a false armblade over it!"))
		return FALSE
	var/obj/item/rogueweapon/changeling_armblade/false/blade = new(victim)
	blade.fit_to(victim)
	if(!victim.put_in_hands(blade))
		qdel(blade)
		return FALSE
	victim.visible_message(span_warning("A grotesque blade forms around [victim]'s arm!"), span_userdanger("My arm twists and mutates, transforming into a horrific monstrosity!"), span_hear("I hear organic matter ripping and tearing!"))
	playsound(victim, 'modular_ww2/sound/changeling/blobattack.ogg', 30, TRUE)
	addtimer(CALLBACK(blade, TYPE_PROC_REF(/obj/item/rogueweapon/changeling_armblade/false, wither)), 1 MINUTES)
	log_combat(user, victim, "stung", "false armblade sting")
	return TRUE

/datum/action/changeling/sting/extract_dna
	name = "Extract DNA Sting"
	desc = "We stealthily sting a target and extract their DNA. Costs 25 chemicals."
	helptext = "Will give us the DNA of our target, allowing us to transform into them. This will render us unable to absorb their body fully later."
	button_icon_state = "extract_dna_sting"
	chemical_cost = 25
	dna_cost = 0

/datum/action/changeling/sting/extract_dna/can_sting(mob/living/user, mob/living/victim)
	. = ..()
	if(!.)
		return
	var/datum/antagonist/changeling/changeling = get_changeling()
	return changeling.can_absorb_dna(victim)

/datum/action/changeling/sting/extract_dna/sting_action(mob/living/user, mob/living/victim)
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.add_new_profile(victim)
	log_combat(user, victim, "stung", "extraction sting")
	return TRUE

/datum/action/changeling/sting/mute
	name = "Mute Sting"
	desc = "We silently sting a person, completely silencing them for a short time. Costs 20 chemicals."
	helptext = "Does not provide a warning to the victim that they have been stung, until they try to speak and cannot. Lasts one minute."
	button_icon_state = "mute_sting"
	chemical_cost = 20
	dna_cost = 2

/datum/action/changeling/sting/mute/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/target_mob = victim
	target_mob.silent += 30 // counted down every 2 seconds
	log_combat(user, victim, "stung", "mute sting")
	return TRUE

/datum/action/changeling/sting/blind
	name = "Blind Sting"
	desc = "We temporarily blind our victim. Costs 25 chemicals."
	helptext = "This sting completely blinds a target for a short time, and leaves them with blurred vision for a long time. Does not work if the target has no eyes."
	button_icon_state = "blind_sting"
	chemical_cost = 25
	dna_cost = 1

/datum/action/changeling/sting/blind/sting_action(mob/living/user, mob/living/victim)
	var/obj/item/organ/eyes/eyes = victim.getorganslot(ORGAN_SLOT_EYES)
	if(!eyes)
		user.balloon_alert(user, "no eyes!")
		return FALSE
	to_chat(victim, span_danger("My eyes burn horrifically!"))
	eyes.applyOrganDamage(eyes.maxHealth * 0.8)
	victim.blind_eyes(20) // counted down every 2 seconds
	victim.blur_eyes(40)
	log_combat(user, victim, "stung", "blind sting")
	return TRUE

/datum/action/changeling/sting/hallucination
	name = "Hallucination Sting"
	desc = "We cause mass terror to our victim. Costs 10 chemicals."
	helptext = "We evolve the ability to sting a target with a powerful hallucinogenic chemical. The target does not notice they have been stung, and the effect occurs after 30 to 60 seconds."
	button_icon_state = "hallucination_sting"
	chemical_cost = 10
	dna_cost = 1

/datum/action/changeling/sting/hallucination/sting_action(mob/living/user, mob/living/victim)
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(changeling_hallucinate), victim), rand(30 SECONDS, 60 SECONDS))
	log_combat(user, victim, "stung", "hallucination sting")
	return TRUE

/proc/changeling_hallucinate(mob/living/victim)
	if(!QDELETED(victim))
		victim.hallucination += 90 // counted down every 2 seconds

/datum/action/changeling/sting/cryo
	name = "Cryogenic Sting"
	desc = "We silently sting our victim with a cocktail of chemicals that freezes them from the inside. Costs 15 chemicals."
	helptext = "Does not provide a warning to the victim, though they will likely realize they are suddenly freezing."
	button_icon_state = "cryogenic_sting"
	chemical_cost = 15
	dna_cost = 2

/datum/action/changeling/sting/cryo/sting_action(mob/living/user, mob/living/victim)
	victim.apply_status_effect(/datum/status_effect/changeling_cryo)
	log_combat(user, victim, "stung", "cryogenic sting")
	return TRUE

/// Stands in for 30 units of tgstation's frost oil.
/datum/status_effect/changeling_cryo
	id = "changeling_cryo"
	duration = 40 SECONDS
	alert_type = null

/datum/status_effect/changeling_cryo/tick()
	if(owner.bodytemperature > 130)
		owner.adjust_bodytemperature(-15)
	if(prob(10))
		owner.apply_status_effect(/datum/status_effect/buff/frost)
