// What a bullet does to a body. Tuning lives in code/__DEFINES/ww2_firearms.dm.
// Bullets leave wounds, and untreated wounds kill. Only a point-blank headshot on someone helpless kills outright.

/// The blow behind a stopped bullet. Applied apart from the hit itself, so it cannot open a wound.
/obj/projectile/bullet/modern/proc/inflict_blunt_trauma(mob/living/victim, base_damage)
	if(victim.stat == DEAD || (victim.status_flags & GODMODE))
		return
	var/bruise = max(WW2_BLUNT_TRAUMA_MIN, base_damage * WW2_BLUNT_TRAUMA_SHARE)
	victim.apply_damage(bruise * (1 - victim.get_bruise_padding(def_zone)), BRUTE, def_zone) // gambesons, see code/armor/padding.dm

/// Armor caught the bullet. It still knocks the wind out of the wearer, unless the armor is far too good for it.
/obj/projectile/bullet/modern/proc/stopped_by_armor(mob/living/carbon/human/victim, base_damage, armor_rating)
	var/pellet = istype(src, /obj/projectile/bullet/modern/pellet) // one line per shot, not per pellet
	if(is_outclassed_by(armor_rating))
		if(!pellet)
			to_chat(victim, span_notice("The [caliber_name] round flattens against my armor. I barely feel it."))
		return
	victim.stamina_add(base_damage * WW2_STOPPED_STAMINA_MULT)
	victim.Slowdown(1)
	shake_camera(victim, 1, 1)
	if(pellet)
		return
	if(victim.get_bruise_padding(def_zone))
		to_chat(victim, span_warning("My armor stops the [caliber_name] round and my padding soaks up most of the blow, but it still knocks the wind out of me!"))
	else
		to_chat(victim, span_warning("My armor stops the [caliber_name] round, but the blow bruises me and knocks the wind out of me!"))

/// Rolls for a critical wound. Unlike melee, this does not wait for the body part to be nearly destroyed.
/obj/projectile/bullet/modern/proc/inflict_gunshot(mob/living/carbon/human/victim, penetrating_damage)
	var/obj/item/bodypart/struck = victim.get_bodypart(check_zone(def_zone))
	if(!struck?.is_organic_limb())
		return
	if(!prob(penetrating_damage * WW2_CRITICAL_CHANCE_MULT))
		return
	if(victim.try_resist_critical())
		victim.next_attack_msg += span_crit(" Critical resistance! [victim] shrugs off the worst of it!")
		return
	// The first wound that fits is applied, so a second critical does not land on an already torn heart for nothing.
	for(var/wound_type in get_gunshot_wounds(struck, penetrating_damage))
		if(struck.has_wound(wound_type))
			continue
		if(struck.add_wound(wound_type, FALSE, TRUE))
			break
	if(struck.body_zone == BODY_ZONE_L_LEG || struck.body_zone == BODY_ZONE_R_LEG)
		victim.Knockdown(2 SECONDS)

/// Wounds to try on this body part, in order of preference.
/obj/projectile/bullet/modern/proc/get_gunshot_wounds(obj/item/bodypart/struck, penetrating_damage)
	switch(def_zone)
		if(BODY_ZONE_PRECISE_NECK)
			return list(/datum/wound/artery/neck, /datum/wound/fracture/neck)
		if(BODY_ZONE_PRECISE_GROIN)
			return list(/datum/wound/fracture/groin, /datum/wound/gunshot/gut, /datum/wound/artery)
	var/worst_first = prob(max(WW2_WORST_WOUND_MIN_CHANCE, penetrating_damage))
	if(def_zone == BODY_ZONE_PRECISE_STOMACH)
		if(worst_first)
			return list(/datum/wound/slash/disembowel, /datum/wound/gunshot/gut, /datum/wound/artery) // guts everywhere
		return list(/datum/wound/gunshot/gut, /datum/wound/slash/disembowel, /datum/wound/artery)
	switch(struck.body_zone)
		if(BODY_ZONE_HEAD)
			if(worst_first)
				return list(/datum/wound/gunshot/brain, /datum/wound/fracture/head, /datum/wound/artery)
			return list(/datum/wound/fracture/head, /datum/wound/artery, /datum/wound/gunshot/brain)
		if(BODY_ZONE_CHEST)
			if(worst_first)
				return list(/datum/wound/artery/chest/torn_heart, /datum/wound/gunshot/lung, /datum/wound/fracture/chest)
			if(prob(50))
				return list(/datum/wound/fracture/chest, /datum/wound/gunshot/lung, /datum/wound/artery/chest/torn_heart) // broken ribs
			return list(/datum/wound/gunshot/lung, /datum/wound/fracture/chest, /datum/wound/artery/chest/torn_heart)
	return prob(50) ? list(/datum/wound/fracture, /datum/wound/artery) : list(/datum/wound/artery, /datum/wound/fracture)

/// Point-blank, with the victim down or dying: the only case where a gunshot kills outright.
/obj/projectile/bullet/modern/proc/is_execution(mob/living/carbon/human/victim)
	if(!skull_burster || !firer || firer == victim)
		return FALSE
	if(check_zone(def_zone) != BODY_ZONE_HEAD || def_zone == BODY_ZONE_PRECISE_NECK)
		return FALSE
	if(get_dist(starting || firer, victim) > 1)
		return FALSE
	return !(victim.mobility_flags & MOBILITY_STAND) || victim.InCritical() || victim.stat == DEAD

/// A muzzle pressed to a helpless head does not wander off to the chest.
/obj/projectile/bullet/modern/prehit(atom/target)
	. = ..()
	if(ishuman(target) && is_execution(target))
		true_aim = TRUE

/// Ruins the face and blows the brain out of the skull.
/obj/projectile/bullet/modern/proc/burst_skull(mob/living/carbon/human/victim)
	var/obj/item/bodypart/head/struck = victim.get_bodypart(BODY_ZONE_HEAD)
	if(!struck?.is_organic_limb())
		return
	if(!struck.has_wound(/datum/wound/facial/disfigurement, TRUE))
		struck.add_wound(/datum/wound/facial/disfigurement, TRUE, FALSE)
	var/obj/item/organ/brain/brain = victim.getorganslot(ORGAN_SLOT_BRAIN)
	if(!brain)
		return
	var/turf/landing = get_turf(victim)
	victim.visible_message(span_userdanger("[victim]'s skull bursts open, and [victim.p_their()] brain spills out!"))
	playsound(victim, "headcrush", 100, TRUE)
	new /obj/effect/decal/cleanable/blood/gibs(landing)
	brain.Remove(victim) // kills the victim: brains are vital
	if(!QDELETED(brain))
		brain.forceMove(landing)

/// How long someone stays on their feet after a bullet tears their heart.
#define TORN_HEART_BLACKOUT_DELAY (5 SECONDS)
/// Blood that gushes out as they black out, on top of the regular bleeding.
#define TORN_HEART_GUSH 60

/// The regular aortic wound (bleeding, vomiting blood) with a failing heart behind it.
/// The victim has a few seconds before the blood loss knocks them out. They stay out, and die in about a minute, unless someone closes the hole.
/datum/wound/artery/chest/torn_heart
	name = "torn heart"
	check_name = span_artery("<B>TORN HEART</B>")
	crit_message = list(
		"The bullet tears through %VICTIM's heart!",
		"Blood pumps from the hole over %VICTIM's heart!",
	)
	/// TRUE once the blood loss has knocked the victim out.
	var/blacked_out = FALSE

/datum/wound/artery/chest/torn_heart/on_mob_gain(mob/living/affected)
	. = ..()
	to_chat(affected, span_userdanger("Blood is pouring out of me! Everything is going dark..."))
	affected.blur_eyes(10)
	addtimer(CALLBACK(src, PROC_REF(black_out), affected), TORN_HEART_BLACKOUT_DELAY)

/// Too much blood is gone to stay awake.
/datum/wound/artery/chest/torn_heart/proc/black_out(mob/living/affected)
	if(QDELETED(affected) || owner != affected || affected.stat == DEAD || is_closed_up())
		return
	if(HAS_TRAIT(affected, TRAIT_BLOODLOSS_IMMUNE) || HAS_TRAIT(affected, TRAIT_NO_BLOODLOSS_EFFECTS))
		return
	blacked_out = TRUE
	affected.visible_message(
		span_danger("Blood gushes from [affected]'s chest, and [affected.p_their()] eyes roll back!"),
		span_userdanger("I've lost too much blood..."),
	)
	affected.bleed(TORN_HEART_GUSH)
	affected.Unconscious(10 SECONDS)

/datum/wound/artery/chest/torn_heart/on_life()
	. = ..()
	if(!owner || owner.stat == DEAD || is_closed_up())
		return
	if(blacked_out)
		owner.Unconscious(6 SECONDS) // does not add up, so they come to soon after the hole is closed
	if(!HAS_TRAIT(owner, TRAIT_NOBREATH))
		owner.adjustOxyLoss(5)

#undef TORN_HEART_BLACKOUT_DELAY
#undef TORN_HEART_GUSH

/// Sewing clears can_sew and cauterizing stops the bleeding. Either one closes the hole.
/datum/wound/proc/is_closed_up()
	return !can_sew || !bleed_rate

/datum/wound/gunshot
	name = "gunshot wound"
	check_name = span_artery("<B>GUNSHOT</B>")
	severity = WOUND_SEVERITY_CRITICAL
	sound_effect = 'sound/combat/crit.ogg'
	whp = 60
	sewn_whp = 25
	bleed_rate = 8
	sewn_bleed_rate = 0.2
	clotting_threshold = 2
	clotting_rate = 0.05
	woundpain = 60
	sewn_woundpain = 25
	sew_threshold = 100
	can_sew = TRUE
	can_cauterize = TRUE
	critical = TRUE
	embed_chance = 0

/datum/wound/gunshot/can_stack_with(datum/wound/other)
	return other.type != type

/datum/wound/gunshot/on_mob_gain(mob/living/affected)
	. = ..()
	affected.emote("paincrit", forced = TRUE)
	affected.Slowdown(20)
	shake_camera(affected, 2, 2)

/// Air leaks into the chest: the victim slowly suffocates until it is sewn or cauterized shut.
/datum/wound/gunshot/lung
	name = "sucking chest wound"
	check_name = span_artery("<B>PUNCTURED LUNG</B>")
	crit_message = list(
		"Air whistles through the hole in %VICTIM's chest!",
		"%VICTIM's lung is punctured!",
	)

/datum/wound/gunshot/lung/on_mob_gain(mob/living/affected)
	. = ..()
	to_chat(affected, span_userdanger("I can't... catch my breath! I need this hole closed!"))

/datum/wound/gunshot/lung/on_life()
	. = ..()
	if(!owner || owner.stat == DEAD || is_closed_up() || HAS_TRAIT(owner, TRAIT_NOBREATH))
		return
	owner.adjustOxyLoss(6)
	if(prob(15))
		owner.emote("gasp")

/// Slow, filthy and agonizing.
/datum/wound/gunshot/gut
	name = "gutshot"
	check_name = span_artery("<B>GUTSHOT</B>")
	crit_message = list(
		"%VICTIM doubles over, clutching their belly!",
		"The bullet tears through %VICTIM's guts!",
	)
	bleed_rate = 12
	clotting_threshold = 4
	woundpain = 100
	sewn_woundpain = 40

/datum/wound/gunshot/gut/on_life()
	. = ..()
	if(!iscarbon(owner) || owner.stat || is_closed_up())
		return
	if(prob(6))
		var/mob/living/carbon/carbon_owner = owner
		carbon_owner.vomit(1, blood = TRUE, stun = TRUE)

/// Out cold at once, then bleeding out through the skull.
/datum/wound/gunshot/brain
	name = "gunshot wound to the head"
	check_name = span_artery("<B>SHOT THROUGH THE SKULL</B>")
	severity = WOUND_SEVERITY_FATAL
	crit_message = list(
		"The bullet punches through %VICTIM's skull!",
		"%VICTIM's head snaps back in a spray of blood!",
	)
	sound_effect = "headcrush"
	bleed_rate = 30
	clotting_threshold = 15
	woundpain = 100
	mortal = TRUE

/datum/wound/gunshot/brain/on_mob_gain(mob/living/affected)
	. = ..()
	affected.Unconscious(20 SECONDS)
