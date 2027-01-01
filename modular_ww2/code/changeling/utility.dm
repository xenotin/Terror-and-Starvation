// ---------- Anatomic Panacea

/datum/action/changeling/panacea
	name = "Anatomic Panacea"
	desc = "Expels impurifications from our form; curing diseases, removing parasites, sobering us, purging toxins, and curing traumas and brain damage. Costs 20 chemicals."
	helptext = "Can be used while unconscious."
	button_icon_state = "anatomic_panacea"
	category = "utility"
	chemical_cost = 20
	dna_cost = 1
	req_stat = UNCONSCIOUS

/datum/action/changeling/panacea/sting_action(mob/living/user, mob/living/victim)
	to_chat(user, span_notice("We cleanse impurities from our form."))
	var/mob/living/carbon/human/body = user
	var/obj/item/organ/changeling_egg/egg = body.getorganslot(ORGAN_SLOT_CHANGELING_EGG)
	if(egg)
		egg.Remove(body)
		egg.forceMove(get_turf(body))
		body.vomit(0)
	body.reagents?.clear_reagents()
	body.setToxLoss(0)
	body.drunkenness = 0
	body.hallucination = 0
	body.setOrganLoss(ORGAN_SLOT_BRAIN, 0)
	body.cure_all_traumas(TRAUMA_RESILIENCE_LOBOTOMY)
	for(var/datum/wound/wound as anything in body.get_wounds())
		if(wound.werewolf_infection_timer)
			deltimer(wound.werewolf_infection_timer)
			wound.werewolf_infection_timer = null
	return TRUE

// ---------- Augmented Eyesight

/datum/action/changeling/augmented_eyesight
	name = "Augmented Eyesight"
	desc = "Creates more light sensing rods in our eyes, allowing our vision to penetrate most blocking objects."
	helptext = "Grants us x-ray vision while it is on. While it is off, our eyes are shielded from flashes of light."
	button_icon_state = "augmented_eyesight"
	category = "utility"
	dna_cost = 2

/datum/action/changeling/augmented_eyesight/on_purchase(mob/user)
	. = ..()
	set_flash_protection(user, FLASH_PROTECTION_WELDER)

/datum/action/changeling/augmented_eyesight/proc/set_flash_protection(mob/living/user, amount)
	var/obj/item/organ/eyes/eyes = user.getorganslot(ORGAN_SLOT_EYES)
	if(eyes)
		eyes.flash_protect = isnull(amount) ? initial(eyes.flash_protect) : amount

/datum/action/changeling/augmented_eyesight/sting_action(mob/living/user, mob/living/victim)
	if(!user.getorganslot(ORGAN_SLOT_EYES))
		user.balloon_alert(user, "no eyes!")
		return FALSE
	active = !active
	if(active)
		ADD_TRAIT(user, TRAIT_XRAY_VISION, CHANGELING_TRAIT)
		set_flash_protection(user, FLASH_PROTECTION_SENSITIVE)
		to_chat(user, span_changeling("We adjust our eyes to sense prey through walls."))
	else
		REMOVE_TRAIT(user, TRAIT_XRAY_VISION, CHANGELING_TRAIT)
		set_flash_protection(user, FLASH_PROTECTION_WELDER)
		to_chat(user, span_changeling("We adjust our eyes to protect them from bright lights."))
	user.update_sight()
	return TRUE

/datum/action/changeling/augmented_eyesight/Remove(mob/remove_from)
	active = FALSE
	if(remove_from)
		REMOVE_TRAIT(remove_from, TRAIT_XRAY_VISION, CHANGELING_TRAIT)
		set_flash_protection(remove_from, null)
		remove_from.update_sight()
	return ..()

// ---------- Biodegrade

/datum/action/changeling/biodegrade
	name = "Biodegrade"
	desc = "Dissolves restraints or other objects preventing free movement. Costs 30 chemicals."
	helptext = "This is obvious to nearby people, and can destroy bonds and closets. Works against grabs."
	button_icon_state = "biodegrade"
	category = "utility"
	chemical_cost = 30
	dna_cost = 2
	disabled_by_fire = FALSE

/datum/action/changeling/biodegrade/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/human/body = user
	. = FALSE
	for(var/obj/item/bond in list(body.handcuffed, body.legcuffed))
		if(bond.resistance_flags & (INDESTRUCTIBLE|ACID_PROOF|UNACIDABLE))
			to_chat(body, span_changeling("We cannot use bio-acid to destroy [bond]!"))
			continue
		body.visible_message(span_warning("[body] spews torrents of acid onto [bond], melting it with horrifying ease."), span_warning("We vomit acidic ooze onto our restraints!"), span_hear("I hear retching, then the sizzling of powerful acid."))
		addtimer(CALLBACK(src, PROC_REF(melt_bond), body, bond), 1.5 SECONDS)
		. = TRUE
	var/obj/cage = body.loc
	if(isobj(cage) && !(cage.resistance_flags & (INDESTRUCTIBLE|ACID_PROOF|UNACIDABLE)))
		cage.visible_message(span_warning("Bubbling acid starts spewing out of [cage]..."))
		addtimer(CALLBACK(src, PROC_REF(melt_cage), body, cage), 4 SECONDS)
		. = TRUE
	var/mob/living/captor = body.pulledby
	if(isliving(captor))
		spit_at(body, captor)
		. = TRUE
	if(.)
		playsound(body, 'modular_ww2/sound/changeling/bileworm_spit.ogg', 50, TRUE)
	else
		body.balloon_alert(body, "already free!")

/datum/action/changeling/biodegrade/proc/melt_bond(mob/living/carbon/human/body, obj/item/bond)
	if(QDELETED(body) || QDELETED(bond) || (body.handcuffed != bond && body.legcuffed != bond))
		return
	body.visible_message(span_warning("[bond] dissolves into a puddle of sizzling goop."))
	body.uncuff()
	if(!QDELETED(bond))
		qdel(bond)

/datum/action/changeling/biodegrade/proc/melt_cage(mob/living/carbon/human/body, obj/cage)
	if(QDELETED(body) || QDELETED(cage) || body.loc != cage)
		return
	cage.visible_message(span_warning("[cage]'s hinges dissolve, and it falls apart!"))
	body.forceMove(cage.drop_location())
	cage.deconstruct(FALSE)

/datum/action/changeling/biodegrade/proc/spit_at(mob/living/body, mob/living/captor)
	if(IS_CHANGELING(captor))
		body.visible_message(span_danger("[body] spews a mist of sizzling acid onto [captor]... but nothing happens!"))
		to_chat(captor, span_changeling("Our prey attempts to dissuade us with one of our biology's simplest adaptions. Quaint."))
		return
	body.visible_message(span_danger("[body] spews a mist of sizzling acid onto [captor], using the opportunity to wrestle away."), span_changeling("We spray bio-acid on our captor."), span_hear("I hear retching, then sizzling, quickly muffled by a loud keening of pain."))
	captor.adjustFireLoss(18)
	captor.Stun(2 SECONDS)
	captor.emote("scream")
	captor.stop_pulling()
	log_combat(body, captor, "spat acid at", addition = "(biodegrade)")

// ---------- Resonant Shriek

/datum/action/changeling/resonant_shriek
	name = "Resonant Shriek"
	desc = "Our lungs and vocal cords shift, allowing us to emit a noise that deafens and confuses non-changelings, causing them to lose some control over their movements. Best used to stop prey from escaping. Costs 20 chemicals."
	helptext = "Emits a high-frequency sound that confuses and deafens people within 4 paces to hamper their movement, and snuffs out nearby lights."
	button_icon_state = "resonant_shriek"
	category = "combat"
	chemical_cost = 20
	dna_cost = 1
	disabled_by_fire = FALSE

/datum/action/changeling/resonant_shriek/sting_action(mob/living/user, mob/living/victim)
	playsound(user, 'modular_ww2/sound/changeling/screech.ogg', 100)
	user.visible_message(span_danger("[user] lets out a piercing shriek!"))
	for(var/mob/living/listener in get_hearers_in_view(4, user))
		if(listener == user || IS_CHANGELING(listener))
			continue
		listener.adjustEarDamage(0, 30) // counted down every 2 seconds
		listener.confused += 12
		listener.Jitter(50)
	for(var/obj/machinery/light/rogue/light in range(4, user))
		light.extinguish()
	for(var/obj/item/flashlight/flare/torch/torch in range(4, user))
		torch.extinguish()
	return TRUE

// ---------- Strained Muscles

/datum/action/changeling/strained_muscles
	name = "Strained Muscles"
	desc = "We evolve the ability to reduce the acid buildup in our muscles, allowing us to move much faster."
	helptext = "The strain will make us tired, and we will rapidly become fatigued. Cannot be used in lesser form."
	button_icon_state = "strained_muscles"
	category = "utility"
	dna_cost = 1
	disabled_by_fire = FALSE
	/// Grows while we run and shrinks while we rest.
	var/stacks = 0

/datum/action/changeling/strained_muscles/sting_action(mob/living/user, mob/living/victim)
	if(active)
		relax(user)
		return TRUE
	active = TRUE
	to_chat(user, span_notice("Our muscles tense and strengthen."))
	user.add_movespeed_modifier(MOVESPEED_ID_CHANGELING_MUSCLES, update = TRUE, priority = 100, multiplicative_slowdown = -0.55, blacklisted_movetypes = (FLYING|FLOATING))
	strain(user)
	return TRUE

/datum/action/changeling/strained_muscles/proc/strain(mob/living/user)
	if(QDELETED(src) || QDELETED(user) || !active || user != owner)
		return
	if(user.stat != CONSCIOUS || user.stamina >= user.max_stamina * 0.9)
		to_chat(user, span_notice("Our muscles relax without the energy to strengthen them."))
		relax(user)
		user.Paralyze(4 SECONDS)
		return
	stacks++
	user.stamina_add(stacks * 1.3)
	if(stacks == 11)
		to_chat(user, span_warning("Our legs are really starting to hurt..."))
	addtimer(CALLBACK(src, PROC_REF(strain), user), 4 SECONDS, TIMER_UNIQUE|TIMER_OVERRIDE)

/datum/action/changeling/strained_muscles/proc/relax(mob/living/user)
	if(!active)
		return
	active = FALSE
	user.remove_movespeed_modifier(MOVESPEED_ID_CHANGELING_MUSCLES)
	to_chat(user, span_notice("Our muscles relax."))
	if(stacks >= 10)
		to_chat(user, span_danger("We collapse in exhaustion."))
		user.Paralyze(6 SECONDS)
		user.emote("gasp")
	recover()

/datum/action/changeling/strained_muscles/proc/recover()
	if(QDELETED(src) || active || stacks <= 0)
		return
	stacks--
	addtimer(CALLBACK(src, PROC_REF(recover)), 2 SECONDS, TIMER_UNIQUE|TIMER_OVERRIDE)

/datum/action/changeling/strained_muscles/Remove(mob/remove_from)
	active = FALSE
	remove_from?.remove_movespeed_modifier(MOVESPEED_ID_CHANGELING_MUSCLES)
	return ..()

// ---------- Pheromone Receptors

/datum/action/changeling/pheromone_receptors
	name = "Pheromone Receptors"
	desc = "We attune our senses to track other changelings by scent. The closer they are, the easier we can find them."
	helptext = "We will know the general direction of changelings within 25 paces, until we are within 10. Our chemical generation is slowed while this is active."
	button_icon_state = "pheromone_receptors"
	category = "utility"
	dna_cost = 2

/datum/action/changeling/pheromone_receptors/sting_action(mob/living/user, mob/living/victim)
	if(stop_smelling(user))
		to_chat(user, span_notice("We stop searching for now."))
		return TRUE
	active = TRUE
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling.chem_recharge_slowdown += 0.25
	user.apply_status_effect(/datum/status_effect/changeling_pheromones)
	to_chat(user, span_warning("We search for the scent of any nearby changelings."))
	return TRUE

/datum/action/changeling/pheromone_receptors/proc/stop_smelling(mob/living/user)
	if(!active)
		return FALSE
	active = FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(changeling)
		changeling.chem_recharge_slowdown -= 0.25
	if(isliving(user))
		user.remove_status_effect(/datum/status_effect/changeling_pheromones)
	return TRUE

/datum/action/changeling/pheromone_receptors/Remove(mob/remove_from)
	stop_smelling(remove_from)
	return ..()

/datum/status_effect/changeling_pheromones
	id = "changeling_pheromones"
	duration = -1
	tick_interval = 2 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/changeling_pheromones

/datum/status_effect/changeling_pheromones/tick()
	if(!linked_alert)
		return
	var/turf/here = get_turf(owner)
	var/list/scents = list()
	for(var/datum/antagonist/changeling/other in GLOB.antagonists)
		var/mob/living/body = other.owner?.current
		if(!isliving(body) || body == owner || body.stat == DEAD)
			continue
		var/turf/there = get_turf(body)
		if(!there || there.z != here?.z)
			continue
		var/distance = get_dist(here, there)
		if(distance < 25)
			scents[there] = 25 ** 2 - distance ** 2 // biased towards the closest
	if(!length(scents))
		linked_alert.maptext = null
		linked_alert.desc = "We smell no others."
		return
	var/turf/source = pickweight(scents)
	if(get_dist(here, source) <= 10)
		linked_alert.maptext = "<center><b>HERE</b></center>"
		linked_alert.desc = "One of us is very close."
		return
	var/direction = dir2text(get_dir(here, source))
	linked_alert.maptext = "<center><b>[uppertext(direction)]</b></center>"
	linked_alert.desc = "We smell one of us to the [direction]."

/atom/movable/screen/alert/status_effect/changeling_pheromones
	name = "Pheromone Scent"
	desc = "The nose always knows."
	icon = CHANGELING_ACTION_ICON
	icon_state = "pheromone_receptors"
	maptext_width = 96
	maptext_x = -32
	maptext_y = -10
