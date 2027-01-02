// Somebody who fires a gun into their own mouth dies on the spot, whatever they wear and however healthy they are.
// Buckshot and rounds weaker than 9mm don't kill outright. They hurt as usual, and may ruin the face and crack the skull.

/obj/projectile
	/// Kills outright when fired into the shooter's own mouth.
	var/lethal_in_mouth = TRUE

/// TRUE for guns, and FALSE for the bows, crossbows and slings that are guns only in code.
/obj/item/gun/proc/is_firearm()
	return FALSE

/obj/item/gun/ballistic/modern/is_firearm()
	return TRUE

/obj/item/gun/ballistic/firearm/is_firearm()
	return TRUE

/obj/item/gun/ballistic/heavysniper/is_firearm()
	return TRUE

/obj/item/gun/ballistic/revolver/rune/is_firearm()
	return TRUE

/// Called once a shot at the shooter themself has gone off.
/obj/item/gun/proc/finish_mouth_shot(mob/living/user, obj/projectile/fired_round)
	if(!is_firearm() || !isliving(user) || QDELETED(user) || user.stat == DEAD || user.zone_selected != BODY_ZONE_PRECISE_MOUTH)
		return
	if((user.status_flags & GODMODE) || HAS_TRAIT(user, TRAIT_NODEATH))
		return
	var/obj/item/bodypart/head = user.get_bodypart(BODY_ZONE_HEAD)
	if(!head)
		return
	if(fired_round && !initial(fired_round.lethal_in_mouth))
		if(!prob(WW2_WEAK_MOUTH_SHOT_CHANCE))
			return
		if(!head.has_wound(/datum/wound/facial/disfigurement, TRUE))
			head.add_wound(/datum/wound/facial/disfigurement)
		if(!head.has_wound(/datum/wound/fracture/head, TRUE))
			head.add_wound(/datum/wound/fracture/head, FALSE, TRUE)
		return
	head.add_wound(/datum/wound/fracture/head/brain)
	user.death()
