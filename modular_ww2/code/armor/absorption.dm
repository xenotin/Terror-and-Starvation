// Metal armor takes a share off every blow, burn and arrow that gets past it. Bullets and mage spells go by ballistic ratings alone.
// The metal is told by its ballistic rating. Loadout reproductions get nothing extra.

/obj/item/clothing
	/// Set on anything from the loadout menu.
	var/is_reproduction = FALSE

/// Share of the damage that got past the armor here which the metal still soaks up, from 0 to 1.
/mob/living/proc/get_metal_absorption(def_zone)
	return 0

/mob/living/carbon/human/get_metal_absorption(def_zone)
	. = 0
	if(isbodypart(def_zone))
		var/obj/item/bodypart/part = def_zone
		def_zone = part.body_zone
	if(def_zone == BODY_ZONE_TAUR)
		def_zone = BODY_ZONE_L_LEG
	for(var/obj/item/clothing/worn in list(head, wear_mask, wear_neck, cloak, wear_armor, wear_shirt, gloves, wear_wrists, wear_pants, shoes, belt))
		if(!worn.ballistic_rating || !zone2covered(def_zone, worn.body_parts_covered_dynamic))
			continue
		. = max(., worn.get_metal_absorption())

/// Helmets are rated 10 to 15 higher than other armor of the same metal, which doesn't make them a better metal.
/obj/item/clothing/proc/get_metal_absorption()
	if(is_reproduction || (max_integrity && (obj_integrity <= 0 || obj_broken)))
		return 0
	var/rating = get_ballistic_rating()
	if(rating >= 85)
		return WW2_ABSORB_BLACKSTEEL
	if(rating >= (istype(src, /obj/item/clothing/head) ? 60 : 50))
		return WW2_ABSORB_STEEL
	if(rating >= 35)
		return WW2_ABSORB_IRON
	return 0
