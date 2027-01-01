/// Everything needed to look like someone: their body, their face, their voice, and what they wore.
/datum/changeling_profile
	var/name = "a bug"
	var/datum/dna/dna
	/// Shown in the shape menu.
	var/image/snapshot
	/// Plain variables of the human, by name.
	var/list/body_vars = list()
	/// Hair, faces and the like, by body zone.
	var/list/features = list()
	/// Worn clothes: slot name = list(variable = value).
	var/list/clothes = list()

	/// Copied straight from the body. Ratwood keeps a player's own OOC notes and preferences out of disguises, and so do we.
	var/static/list/copied_body_vars = list(
		"gender", "age", "skin_tone", "mutant_skin", "hair_color", "hairstyle", "facial_hair_color", "facial_hairstyle", "eye_color",
		"voice_color", "voice_pitch", "detail_color", "lip_style", "lip_color", "shavelevel", "has_stubble", "accessory", "detail",
		"voice_type", "pronouns", "vocal_bark", "vocal_bark_id", "vocal_speed", "vocal_pitch", "vocal_pitch_range", "vocal_volume",
		"char_accent", "job", "advjob", "social_rank", "flavortext", "rumour", "noble_gossip", "origin", "mob_descriptors", "deathsound",
		"headshot_link", "headshot_zoom", "headshot_x", "headshot_y", "headshot_framed", "headshot_frame_chat")
	/// Everything that decides what a piece of clothing looks like.
	var/static/list/copied_item_vars = list(
		"name", "desc", "icon", "icon_state", "item_state", "color", "gender", "mob_overlay_icon", "lefthand_file", "righthand_file",
		"alternate_worn_layer", "worn_sprite_sex", "worn_x_dimension", "worn_y_dimension", "sleeved", "sleevetype", "nodismemsleeves",
		"r_sleeve_status", "l_sleeve_status", "r_sleeve_zone", "l_sleeve_zone", "flags_inv", "flags_cover", "body_parts_covered", "body_parts_covered_dynamic",
		"detail_tag", "altdetail_tag", "detail_color", "altdetail_color", "boobed", "boobed_detail", "sleeved_detail",
		"dynamic_hair_suffix", "dynamic_fhair_suffix", "overarmor")
	/// Where each piece goes, and what our copy of it is.
	var/static/list/flesh_slots = list(
		"wear_shirt" = list(SLOT_SHIRT, /obj/item/clothing/suit/changeling_flesh/shirt),
		"wear_pants" = list(SLOT_PANTS, /obj/item/clothing/under/changeling_flesh),
		"wear_armor" = list(SLOT_ARMOR, /obj/item/clothing/suit/changeling_flesh),
		"shoes" = list(SLOT_SHOES, /obj/item/clothing/shoes/changeling_flesh),
		"gloves" = list(SLOT_GLOVES, /obj/item/clothing/gloves/changeling_flesh),
		"wear_wrists" = list(SLOT_WRISTS, /obj/item/clothing/changeling_flesh_wrists),
		"wear_neck" = list(SLOT_NECK, /obj/item/clothing/neck/changeling_flesh),
		"cloak" = list(SLOT_CLOAK, /obj/item/clothing/cloak/changeling_flesh),
		"belt" = list(SLOT_BELT, /obj/item/changeling_flesh),
		"backr" = list(SLOT_BACK_R, /obj/item/changeling_flesh/back),
		"backl" = list(SLOT_BACK_L, /obj/item/changeling_flesh/back),
		"wear_mask" = list(SLOT_WEAR_MASK, /obj/item/clothing/mask/changeling_flesh),
		"head" = list(SLOT_HEAD, /obj/item/clothing/head/changeling_flesh))

/datum/changeling_profile/New(mob/living/carbon/human/source)
	name = source.real_name
	dna = new
	source.dna.real_name = source.real_name
	source.dna.copy_dna(dna)
	dna.organ_dna = source.dna.organ_dna.Copy() // copy_dna leaves this out
	for(var/variable in copied_body_vars)
		if(!(variable in source.vars))
			continue
		var/value = source.vars[variable]
		if(islist(value))
			var/list/value_list = value
			value = value_list.Copy()
		body_vars[variable] = value
	for(var/obj/item/bodypart/part as anything in source.bodyparts)
		features[part.body_zone] = part.bodypart_features?.Copy()
	for(var/slot in flesh_slots)
		var/obj/item/worn = source.vars[slot]
		if(!isclothing(worn) && !istype(worn, /obj/item/storage))
			continue
		var/list/look = list()
		for(var/variable in copied_item_vars)
			if(variable in worn.vars)
				look[variable] = worn.vars[variable]
		clothes[slot] = look
	snapshot = image(source.icon, source.icon_state)
	snapshot.appearance = source.appearance
	snapshot.dir = SOUTH
	snapshot.transform = matrix()
	snapshot.pixel_x = 0
	snapshot.pixel_y = 0
	snapshot.alpha = 255
	snapshot.plane = FLOAT_PLANE
	snapshot.layer = FLOAT_LAYER

/datum/changeling_profile/Destroy()
	QDEL_NULL(dna)
	snapshot = null
	features = null
	return ..()

/// Makes body look like this person. Wounds and lost limbs stay.
/datum/changeling_profile/proc/apply_body(mob/living/carbon/human/body)
	body.set_gender(body_vars["gender"])
	body.set_skin_tone(body_vars["skin_tone"])
	dna.transfer_identity(body)
	for(var/variable in body_vars)
		if(!(variable in body.vars))
			continue
		var/value = body_vars[variable]
		if(islist(value))
			var/list/value_list = value
			value = value_list.Copy()
		body.vars[variable] = value
	// none of these pictures or words are ours to show
	body.nsfwflavortext = null
	body.img_gallery = list()
	body.nsfw_img_gallery = list()
	body.real_name = name
	body.dna.real_name = name
	apply_markings_to_body_parts(body.dna.body_markings, body)
	restore_features(body)
	body.updateappearance(icon_update = 0)
	body.name = body.get_visible_name()
	body.body_overlay_cache_key = null
	body.damage_overlay_cache_key = null
	body.regenerate_icons()
	body.queue_icon_update(PENDING_UPDATE_BODY_REDRAW)

/datum/changeling_profile/proc/restore_features(mob/living/carbon/human/body)
	for(var/obj/item/bodypart/part as anything in body.bodyparts)
		if(!(part.body_zone in features))
			continue
		var/list/zone_features = features[part.body_zone]
		part.bodypart_features = zone_features?.Copy()
		part.set_render_dirty()

/// Grows copies of this person's clothes. Real clothes are left alone.
/datum/changeling_profile/proc/apply_flesh_clothes(mob/living/carbon/human/body)
	for(var/slot in flesh_slots)
		var/obj/item/worn = body.vars[slot]
		if(worn && HAS_TRAIT(worn, TRAIT_CHANGELING_FLESH))
			qdel(worn)
	for(var/slot in clothes)
		if(body.vars[slot])
			continue
		var/list/slot_data = flesh_slots[slot]
		if(!body.dna || (slot_data[1] in body.dna.species.no_equip))
			continue
		var/flesh_type = slot_data[2]
		var/obj/item/flesh = new flesh_type(body)
		var/list/look = clothes[slot]
		for(var/variable in look)
			if(variable in flesh.vars)
				flesh.vars[variable] = look[variable]
		flesh.armor = getArmor()
		flesh.item_flags |= DROPDEL
		flesh.sellprice = 0
		ADD_TRAIT(flesh, TRAIT_CHANGELING_FLESH, CHANGELING_TRAIT)
		body.equip_to_slot(flesh, slot_data[1], TRUE)
		flesh.update_icon()

// ---------- Flesh that looks like clothes. It protects nothing, and it is gone the moment it leaves the body,
// ---------- however that happens: DROPDEL covers dropping, the procs at the bottom cover clicks, drags and other people's hands.

/obj/item/changeling_flesh
	name = "flesh"
	slot_flags = ITEM_SLOT_BELT

/obj/item/changeling_flesh/back
	slot_flags = ITEM_SLOT_BACK

/obj/item/clothing/head/changeling_flesh
	name = "flesh"

/obj/item/clothing/mask/changeling_flesh
	name = "flesh"

/obj/item/clothing/neck/changeling_flesh
	name = "flesh"

/obj/item/clothing/suit/changeling_flesh
	name = "flesh"
	slot_flags = ITEM_SLOT_ARMOR

/obj/item/clothing/suit/changeling_flesh/shirt
	slot_flags = ITEM_SLOT_SHIRT

/obj/item/clothing/under/changeling_flesh
	name = "flesh"
	slot_flags = ITEM_SLOT_PANTS

/obj/item/clothing/shoes/changeling_flesh
	name = "flesh"
	slot_flags = ITEM_SLOT_SHOES

/obj/item/clothing/gloves/changeling_flesh
	name = "flesh"
	slot_flags = ITEM_SLOT_GLOVES

/obj/item/clothing/cloak/changeling_flesh
	name = "flesh"

/obj/item/clothing/changeling_flesh_wrists
	name = "flesh"
	slot_flags = ITEM_SLOT_WRISTS

/obj/item/attack_hand(mob/user)
	if(loc == user && HAS_TRAIT(src, TRAIT_CHANGELING_FLESH) && IS_CHANGELING(user))
		to_chat(user, span_notice("We reabsorb [src] into our body."))
		qdel(src)
		return
	return ..()

/// Dragging it to a hand takes it back too.
/obj/item/MouseDrop(atom/over)
	if(loc == usr && HAS_TRAIT(src, TRAIT_CHANGELING_FLESH) && istype(over, /atom/movable/screen/inventory/hand))
		var/mob/living/wearer = usr
		if(istype(wearer) && !wearer.incapacitated())
			to_chat(wearer, span_notice("We reabsorb [src] into our body."))
			qdel(src)
		return
	return ..()

/// Someone else pulls it off.
/obj/item/doStrip(mob/stripper, mob/owner)
	if(!HAS_TRAIT(src, TRAIT_CHANGELING_FLESH))
		return ..()
	owner.visible_message(span_warning("[src] comes apart in [stripper]'s hands and melts away!"), span_warning("[src] is torn off of us and melts away!"))
	qdel(src)
	return TRUE

/// A blow knocks it off.
/obj/item/clothing/perform_fling(mob/living/carbon/human/H, max_range)
	if(!HAS_TRAIT(src, TRAIT_CHANGELING_FLESH))
		return ..()
	H.visible_message(span_warning("[src] is knocked off of [H] and melts away!"))
	qdel(src)
	H.update_fov_angles()
