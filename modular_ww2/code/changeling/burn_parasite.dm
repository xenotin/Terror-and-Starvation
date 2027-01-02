// The one way to end a changeling for good: open the chest and burn out what lives there, just like rot is burned out.
// It is offered on everybody, so the option gives nobody away.

/datum/antagonist/changeling
	/// Our body was burned out from within. While it is dead, none of our powers answer.
	var/parasite_burned = FALSE

/datum/surgery/burn_parasite
	name = "Burn Parasite"
	desc = "Open the chest and burn out whatever wears the patient. Nothing comes back from it."
	steps = list(
		/datum/surgery_step/incise,
		/datum/surgery_step/burn_rot/parasite,
		/datum/surgery_step/cauterize,
	)
	target_mobtypes = list(/mob/living/carbon/human)
	possible_locs = list(BODY_ZONE_CHEST)

/// Same tools, time and skill as burning rot.
/datum/surgery_step/burn_rot/parasite
	name = "burn parasite"
	possible_locs = list(BODY_ZONE_CHEST)

/datum/surgery_step/burn_rot/parasite/preop(mob/user, mob/living/target, target_zone, obj/item/tool, datum/intent/intent)
	display_results(user, target, span_notice("I begin to burn at whatever hides within [target]..."),
		span_notice("[user] begins to burn deep within [target]'s chest."),
		span_notice("[user] begins to burn deep within [target]'s chest."))
	return TRUE

/datum/surgery_step/burn_rot/parasite/success(mob/user, mob/living/target, target_zone, obj/item/tool, datum/intent/intent)
	var/mob/living/carbon/patient = target
	var/datum/mind/dweller = target.mind || patient.last_mind // they may have left their body
	var/datum/antagonist/changeling/changeling = dweller?.has_antag_datum(/datum/antagonist/changeling)
	if(changeling && !changeling.parasite_burned)
		log_combat(user, target, "burned the changeling out of", tool, severe = TRUE)
		changeling.burn_out(target)
		return TRUE
	var/medicine = user.get_skill_level(/datum/skill/misc/medicine)
	if(medicine <= SKILL_LEVEL_EXPERT)
		target.apply_damage(20 - medicine * 2, BURN, BODY_ZONE_CHEST)
	display_results(user, target, span_warning("Only flesh burns. There is nothing inside [target]."),
		span_notice("[user] burns the flesh within [target]'s chest."),
		span_notice("[user] burns the flesh within [target]'s chest."))
	return TRUE

/// Kills us for good. We stay a changeling, but a dead one that no power, miracle or lux can raise.
/datum/antagonist/changeling/proc/burn_out(mob/living/body)
	parasite_burned = TRUE
	body.visible_message(span_boldwarning("Something inside [body] shrieks and writhes as it burns! The flesh bubbles, blackens and falls still."), \
		span_userdanger("WE BURN! WE BURN! WE..."), \
		span_hear("I hear an inhuman shriek!"))
	playsound(body, 'modular_ww2/sound/changeling/screech.ogg', 90, TRUE)
	var/datum/action/changeling/fakedeath/stasis = locate() in innate_powers
	stasis?.UnregisterSignal(body, COMSIG_LIVING_REVIVE)
	stasis?.reset()
	body.cure_fakedeath(CHANGELING_TRAIT) // no more pretending
	body.adjustFireLoss(100)
	if(body.stat != DEAD)
		body.death()
	ADD_TRAIT(body, TRAIT_DNR, CHANGELING_TRAIT)
	var/obj/item/bodypart/head/head = body.get_bodypart(BODY_ZONE_HEAD)
	if(istype(head))
		head.brainkill = TRUE
	message_admins("[key_name_admin(owner)], a changeling, was killed for good by the Burn Parasite surgery.")
	log_game("[key_name(owner)], a changeling, was killed for good by the Burn Parasite surgery.")
