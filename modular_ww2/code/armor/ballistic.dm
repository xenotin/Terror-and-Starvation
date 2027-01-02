// Ballistic ratings for armor, from 0 to 100. The per-piece values are in ratings.dm.

/obj/item/clothing
	/// How much damage this piece takes off a bullet, before the bullet's own piercing is subtracted from it.
	var/ballistic_rating = 0
	/// Multiplies the integrity that bullets take off this piece, except full-power rifle rounds. Melee wear is not affected.
	var/ballistic_wear_mult = 1
	/// Added to the rating against buckshot and fragments. Mail and leather helmets have it.
	var/fragment_rating_bonus = 0
	/// No bullet gets through or even bruises, not even a .50, but each one takes its full damage off the integrity. Attack spells still go by the rating.
	var/stops_all_bullets = FALSE

/// Broken armor has its ratings wiped, so it stops nothing.
/obj/item/clothing/proc/get_ballistic_rating()
	return has_armor_value() ? ballistic_rating : 0

/// What to call whatever just stopped a bullet completely.
/mob/living/carbon/human/proc/get_bulletproof_cover(def_zone)
	return skin_armor?.stops_all_bullets ? "My ward" : "My armor"

/// Steel and better clangs. Iron, mail of iron, padding and hides do not.
/obj/item/clothing/proc/rings_when_shot()
	return get_ballistic_rating() >= WW2_RATING_CLANG

/obj/item/clothing/suit/roguetown/armor/regenerating/rings_when_shot()
	return FALSE

/obj/item/clothing/suit/roguetown/armor/skin_armor/rings_when_shot()
	return FALSE

/obj/item/clothing/suit/roguetown/armor/manual/rings_when_shot()
	return FALSE

/// Finds the best ballistic armor over the struck zone, wears it down, and returns its rating.
/mob/living/carbon/human/proc/check_ballistic_armor(def_zone, obj/projectile/bullet/modern/bullet)
	if(def_zone == BODY_ZONE_TAUR)
		def_zone = pick(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG)
	else if(get_taur_tail())
		switch(def_zone)
			if(BODY_ZONE_PRECISE_L_FOOT)
				def_zone = BODY_ZONE_L_LEG
			if(BODY_ZONE_PRECISE_R_FOOT)
				def_zone = BODY_ZONE_R_LEG
	var/best_rating = 0
	var/obj/item/clothing/best_armor
	for(var/obj/item/clothing/worn in list(skin_armor, head, wear_mask, wear_wrists, gloves, wear_neck, cloak, wear_armor, wear_shirt, shoes, wear_pants, backr, backl, belt, s_store, glasses, ears, wear_ring))
		if(!zone2covered(def_zone, worn.body_parts_covered_dynamic))
			continue
		if(worn.max_integrity && (worn.obj_integrity <= 0 || worn.obj_broken))
			continue
		var/rating = worn.get_ballistic_rating()
		if(rating && worn.stops_all_bullets && !istype(bullet, /obj/projectile/bullet/modern/spell))
			bullet.struck_ward = TRUE
			worn.take_damage(bullet.damage * bullet.armor_wear_mult, damage_flag = "piercing", sound_effect = FALSE, armor_penetration = 100)
			return rating
		if(istype(bullet, /obj/projectile/bullet/modern/spell))
			rating = min(rating, 100)
		if(rating && istype(bullet, /obj/projectile/bullet/modern/pellet))
			rating += worn.fragment_rating_bonus
		if(rating > best_rating)
			best_rating = rating
			best_armor = worn
	if(!best_armor)
		return 0
	bullet.struck_softening = get_bullet_softening(def_zone, best_armor) // see padding.dm
	if(best_armor.rings_when_shot())
		bullet.struck_steel = TRUE
		if(check_zone(def_zone) == BODY_ZONE_HEAD && def_zone != BODY_ZONE_PRECISE_NECK)
			bullet.play_hit_sound(src, WW2_SOUND_HELMET_HIT, 80, "ww2_armor_hit")
		else
			bullet.play_hit_sound(src, WW2_SOUND_BODY_ARMOR_HIT, 90, "ww2_armor_hit")
	var/wear = bullet.get_armor_wear(best_rating)
	if(!bullet.full_power)
		wear *= best_armor.ballistic_wear_mult
	if(wear)
		best_armor.take_damage(wear, damage_flag = "piercing", sound_effect = FALSE, armor_penetration = 100)
	return best_rating

/// Turns a 0-100 rating into the 0-4 tier that the other armor ratings are drawn with.
/proc/ww2_ballistic_tier(rating)
	if(rating <= 0)
		return 0
	if(rating < 35) // leather and padding
		return 1
	if(rating < 50) // iron
		return 2
	if(rating < 85) // steel and silver
		return 3
	return 4 // sacrificial and blacksteel

/// Damage a round has left after meeting armor of this rating.
/proc/ww2_damage_after_armor(obj/projectile/bullet/modern/bullet, rating)
	if(initial(bullet.unstoppable))
		return initial(bullet.damage)
	return max(0, initial(bullet.damage) - max(0, rating - initial(bullet.piercing)))

/// One line for armor: which rounds it stops, which it weakens and which ignore it.
/proc/ww2_rating_summary(rating)
	var/static/list/cache = list()
	var/key = "[rating]"
	if(cache[key])
		return cache[key]
	var/list/stopped = list()
	var/list/weakened = list()
	var/list/ignored = list()
	for(var/obj/projectile/bullet/modern/bullet as anything in subtypesof(/obj/projectile/bullet/modern))
		var/caliber_name = initial(bullet.caliber_name)
		if(!caliber_name)
			continue
		var/full = initial(bullet.damage)
		var/left = ww2_damage_after_armor(bullet, rating)
		if(left <= 0)
			stopped += caliber_name
		else if(left < full)
			weakened += "[caliber_name] (-[round((1 - left / full) * 100, 1)]%)"
		else
			ignored += caliber_name
	var/list/lines = list()
	if(length(stopped))
		lines += "<b>STOPS (bruises only):</b> [stopped.Join(", ")]"
	if(length(weakened))
		lines += "<b>WEAKENS:</b> [weakened.Join(", ")]"
	if(length(ignored))
		lines += "<b>NO HELP:</b> [rating ? ignored.Join(", ") : "any bullet"]"
	cache[key] = lines.Join("<br>")
	return cache[key]

/// One line for ammunition: what is left of it after common kinds of armor.
/proc/ww2_round_summary(obj/projectile/bullet/modern/bullet)
	if(!ispath(bullet, /obj/projectile/bullet/modern))
		return ""
	var/static/list/examples = list("padded" = WW2_RATING_PADDED, "iron" = WW2_RATING_IRON, "steel plate" = WW2_RATING_STEEL_PLATE, "blacksteel" = WW2_RATING_BLACKSTEEL)
	var/list/parts = list()
	for(var/example in examples)
		var/left = round(ww2_damage_after_armor(bullet, examples[example]), 1)
		parts += "[example] ([examples[example]]): <b>[left || "bruise"]</b>"
	return "<b>[initial(bullet.caliber_name)]</b> damage - unarmored: <b>[initial(bullet.damage)]</b> | [parts.Join(" | ")]"

/// Ballistic rating in the same style as SLASH, STAB and PIERCING.
/obj/item/clothing/proc/get_ballistic_dots(label = "BALLISTIC")
	return colorgrade_rating(label, ww2_ballistic_tier(get_ballistic_rating()), elaborate = TRUE)

/// Which rounds this piece stops, weakens or does nothing against.
/obj/item/clothing/proc/get_ballistic_details()
	if(stops_all_bullets && get_ballistic_rating())
		return "<b>STOPS:</b> every bullet, but each one wears it down"
	. = ww2_rating_summary(get_ballistic_rating())
	if(fragment_rating_bonus && get_ballistic_rating())
		. += "<br><b>PELLETS:</b> rated [get_ballistic_rating() + fragment_rating_bonus] against buckshot and grenade fragments"
	if(bruise_padding)
		. += "<br><b>PADDING:</b> under armor that stops a bullet, -[round(bruise_padding * 100, 1)]% bruising"
	if(bullet_softening)
		. += "<br><b>PADDING:</b> under armor that a bullet gets through, -[round(bullet_softening * 100, 1)]% damage"
