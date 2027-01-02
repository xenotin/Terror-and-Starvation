// The Sleeping Carp, known to every Expert Pugilist. After /tg/station's code/datums/martial/sleeping_carp.dm, AGPL-3.0.
// Fitted to this codebase: armor weakens its blows, batting bullets aside costs stamina, and nothing bats aside a .50.

#define WRIST_WRENCH_COMBO "HG"
#define LAUNCH_KICK_COMBO "HD"
#define DROP_KICK_COMBO "DD"
#define KNEE_STOMACH_COMBO "GH"

/mob/living/carbon/human
	var/datum/martial_art/sleeping_carp/carp_style

/mob/living/carbon/human/Destroy()
	QDEL_NULL(carp_style)
	return ..()

/// The style of a pugilist in combat mode, or null. Goes by the trait, so that it comes and goes with it.
/mob/living/carbon/human/proc/get_carp_style()
	if(!mind || !cmode || istype(src, /mob/living/carbon/human/species/wildshape) || !is_trained_pugilist())
		return
	if(!carp_style)
		carp_style = new
	return carp_style

/datum/martial_art/sleeping_carp
	name = "The Sleeping Carp"
	id = "sleeping carp"

/datum/martial_art/sleeping_carp/Destroy()
	current_target = null
	return ..()

/// Adds a move, and finishes a combo if that was the last of one.
/datum/martial_art/sleeping_carp/proc/strike(element, mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	if(attacker == defender)
		return FALSE
	add_to_streak(element, defender)
	addtimer(CALLBACK(src, PROC_REF(reset_streak)), CARP_STREAK_TIME, TIMER_UNIQUE | TIMER_OVERRIDE)
	if(findtext(streak, WRIST_WRENCH_COMBO))
		reset_streak()
		wrist_wrench(attacker, defender)
		return TRUE
	if(findtext(streak, LAUNCH_KICK_COMBO))
		reset_streak()
		launch_kick(attacker, defender)
		return TRUE
	if(findtext(streak, DROP_KICK_COMBO))
		reset_streak()
		drop_kick(attacker, defender)
		return TRUE
	if(findtext(streak, KNEE_STOMACH_COMBO))
		reset_streak()
		knee_stomach(attacker, defender)
		return TRUE
	return FALSE

/// Hurts one body part, as far as the armor over it lets the blow through. TRUE if it did.
/datum/martial_art/sleeping_carp/proc/hurt(mob/living/carbon/human/attacker, mob/living/carbon/human/defender, zone, damage)
	if(!defender.get_bodypart(check_zone(zone)))
		zone = BODY_ZONE_CHEST
	var/blocked = defender.run_armor_check(zone, "blunt", damage = damage)
	return defender.apply_damage(damage, BRUTE, zone, blocked)

/// Gnashing Teeth: twists the arm and disarms them.
/datum/martial_art/sleeping_carp/proc/wrist_wrench(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	var/zone = (defender.active_hand_index % 2) ? BODY_ZONE_L_ARM : BODY_ZONE_R_ARM
	var/obj/item/bodypart/arm = defender.get_bodypart(zone)
	attacker.do_attack_animation(defender, ATTACK_EFFECT_PUNCH)
	defender.visible_message(span_danger("[attacker] violently twists [defender]'s arm!"), span_userdanger("[attacker] violently twists my arm!"), null, COMBAT_MESSAGE_RANGE)
	playsound(defender, pick('sound/combat/hits/punch/punch (1).ogg', 'sound/combat/hits/punch/punch (2).ogg', 'sound/combat/hits/punch/punch (3).ogg'), 100, TRUE)
	if(hurt(attacker, defender, zone, attacker.get_punch_dmg() * 2) && arm && prob(30))
		arm.add_wound(/datum/wound/dislocation, FALSE, TRUE)
	defender.drop_all_held_items()
	log_combat(attacker, defender, "wrist wrenched (Sleeping Carp)")

/// Crashing Wave Kick: throws them back.
/datum/martial_art/sleeping_carp/proc/launch_kick(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	attacker.do_attack_animation(defender, ATTACK_EFFECT_KICK)
	defender.visible_message(span_danger("[attacker] kicks [defender] square in the chest, sending [defender.p_them()] flying!"), span_userdanger("[attacker] kicks me square in the chest, sending me flying!"), null, COMBAT_MESSAGE_RANGE)
	playsound(defender, 'sound/combat/hits/kick/stomp.ogg', 100, TRUE)
	hurt(attacker, defender, BODY_ZONE_CHEST, attacker.get_punch_dmg() * 1.5)
	log_combat(attacker, defender, "launch kicked (Sleeping Carp)")
	defender.throw_at(get_edge_target_turf(defender, get_dir(attacker, defender) || attacker.dir), 7, 4, attacker)

/// Keelhaul: puts them on the ground, dazed and winded. Disarms those who are there already.
/datum/martial_art/sleeping_carp/proc/drop_kick(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	attacker.do_attack_animation(defender, ATTACK_EFFECT_KICK)
	playsound(defender, 'sound/combat/hits/kick/stomp.ogg', 100, TRUE)
	if(defender.mobility_flags & MOBILITY_STAND)
		defender.visible_message(span_danger("[attacker] kicks [defender] in the head, sending [defender.p_them()] face first into the ground!"), span_userdanger("[attacker] kicks me in the head, sending me face first into the ground!"), null, COMBAT_MESSAGE_RANGE)
		defender.Knockdown(CARP_KNOCKDOWN_TIME)
	else
		defender.visible_message(span_danger("[attacker] kicks [defender] in the head!"), span_userdanger("[attacker] kicks me in the head!"), null, COMBAT_MESSAGE_RANGE)
		defender.drop_all_held_items()
	defender.stamina_add(attacker.get_punch_dmg() * 1.5)
	defender.Dizzy(10)
	defender.blur_eyes(4)
	log_combat(attacker, defender, "drop kicked (Sleeping Carp)")

/// Kraken Wrack: stuns them for a moment and takes their breath, and their words with it.
/datum/martial_art/sleeping_carp/proc/knee_stomach(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	attacker.do_attack_animation(defender, ATTACK_EFFECT_KICK)
	defender.visible_message(span_danger("[attacker] slams [attacker.p_their()] knee into [defender]'s stomach!"), span_userdanger("[attacker] slams [attacker.p_their()] knee into my stomach!"), null, COMBAT_MESSAGE_RANGE)
	playsound(defender, 'sound/combat/hits/kick/stomp.ogg', 100, TRUE)
	defender.stamina_add(attacker.get_punch_dmg())
	defender.Stun(1 SECONDS)
	defender.silent = max(defender.silent, 3)
	defender.losebreath = max(defender.losebreath, 3)
	log_combat(attacker, defender, "kneed in the stomach (Sleeping Carp)")

/datum/martial_art/sleeping_carp/harm_act(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	return strike("H", attacker, defender) // else a normal punch

/datum/martial_art/sleeping_carp/disarm_act(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	if(strike("D", attacker, defender))
		return TRUE
	if(attacker != defender)
		defender.stamina_add(attacker.get_punch_dmg() * 0.5)
	return FALSE // and a normal shove

/datum/martial_art/sleeping_carp/grab_act(mob/living/carbon/human/attacker, mob/living/carbon/human/defender)
	if(strike("G", attacker, defender))
		return TRUE
	if(attacker == defender)
		return FALSE
	if(defender.stat == CONSCIOUS && defender.stamina >= defender.max_stamina * CARP_PINCH_EXHAUSTION)
		defender.visible_message(span_danger("[attacker] pinches a nerve in [defender]'s neck, and [defender.p_they()] go limp!"), span_userdanger("[attacker] pinches something in my neck, and everything goes dark!"), null, COMBAT_MESSAGE_RANGE)
		defender.Unconscious(CARP_PINCH_TIME)
		log_combat(attacker, defender, "nerve pinched (Sleeping Carp)")
	defender.stamina_add(attacker.get_punch_dmg() * 0.5)
	return FALSE // and a normal grab

// ---------- Bare hands against bullets

/// Percent chance to bat a projectile aside. Armor, things in our hands and lying down take away from it.
/mob/living/carbon/human/proc/get_carp_deflect_chance()
	if(!get_carp_style() || stat != CONSCIOUS || incapacitated() || handcuffed || !isturf(loc))
		return 0
	. = 100
	switch(highest_ac_worn())
		if(ARMOR_CLASS_MEDIUM)
			. -= CARP_MEDIUM_ARMOR_PENALTY
		if(ARMOR_CLASS_HEAVY)
			. -= CARP_HEAVY_ARMOR_PENALTY
	for(var/obj/item/held in held_items)
		if(istype(held, /obj/item/grabbing) || held.w_class <= WEIGHT_CLASS_SMALL)
			continue
		if(ispath(held.associated_skill, /datum/skill/combat/unarmed) || ispath(held.associated_skill, /datum/skill/combat/staves) || ispath(held.associated_skill, /datum/skill/combat/knives))
			continue
		. -= held.w_class * 10
	if(!(mobility_flags & MOBILITY_STAND))
		. -= 30
	return max(., 0)

/// Sends a projectile off in some other direction. TRUE if it did.
/mob/living/carbon/human/proc/try_carp_deflect(obj/projectile/incoming)
	if(incoming.unstoppable || incoming.firer == src)
		return FALSE
	if(!prob(get_carp_deflect_chance()))
		return FALSE
	var/effort = max(1, incoming.damage * CARP_DEFLECT_STAMINA)
	if(would_exhaust(effort)) // too tired
		return FALSE
	stamina_add(effort)
	visible_message(span_danger("[src] swats [incoming] aside with [p_their()] bare hands!"), span_danger("I swat [incoming] aside!"), null, COMBAT_MESSAGE_RANGE)
	playsound(src, pick(WW2_SOUND_NEAR_MISS), 75, TRUE)
	retaliate(incoming.firer)
	incoming.firer = src
	incoming.original = get_edge_target_turf(src, pick(GLOB.alldirs)) // no longer aimed at anybody
	incoming.setAngle(rand(0, 359))
	return TRUE

// ---------- The Sleeping Carp tab

/// Given as a verb to pugilists, see explain_firearm_aversion().
/mob/living/carbon/human/proc/recall_teachings()
	set name = "Remember the Basics of Sleeping Carp"
	set category = "Sleeping Carp"
	set desc = "Remember the martial techniques of the Sleeping Carp."

	if(!is_trained_pugilist())
		to_chat(src, span_warning("I never learned the ways of the Sleeping Carp."))
		return
	var/list/lines = list("<b><i>I retreat inward and recall the teachings of the Sleeping Carp...</i></b>")
	lines += "They need combat mode and an empty hand, and the two moves within a few seconds of each other."
	lines += "<b>Gnashing Teeth</b> - Punch, Grab: twists the arm, maybe out of its socket, and makes them drop what they hold."
	lines += "<b>Crashing Wave Kick</b> - Punch, Shove: sends them flying."
	lines += "<b>Keelhaul</b> - Shove, Shove: kicks them to the ground and tires them. If they are down already, disarms them."
	lines += "<b>Kraken Wrack</b> - Grab, Punch: a knee to the stomach. Stuns them for a moment, and they can't speak or chant."
	lines += "<b>Grabs and shoves</b> tire them. Grab somebody who is all but exhausted, and they pass out."
	lines += "<b>Bullets</b>: in combat mode I swat projectiles aside, at the cost of stamina. Medium and heavy armor get in the way, and so does anything big in my hands other than staves, knives and fist weapons. Nothing turns aside a .50."
	lines += "<b>Firearms</b>: I loathe them, and can't fire one."
	to_chat(src, span_info(lines.Join("<br>")))

#undef WRIST_WRENCH_COMBO
#undef LAUNCH_KICK_COMBO
#undef DROP_KICK_COMBO
#undef KNEE_STOMACH_COMBO
