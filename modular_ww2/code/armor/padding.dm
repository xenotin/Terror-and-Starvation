// Padding under the armor soaks up the blow of a bullet that the armor stopped.
// It has no effect on bullets that get through. Tuning is in code/__DEFINES/ww2_firearms.dm.

/obj/item/clothing
	/// Share of the bruise from a stopped bullet that this takes away, from 0 to 1. Layers don't add up, the best one counts.
	var/bruise_padding = 0

/obj/item/clothing/suit/roguetown/armor/gambeson
	bruise_padding = WW2_BRUISE_PADDING

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	bruise_padding = WW2_BRUISE_PADDING_HEAVY

/obj/item/clothing/suit/roguetown/armor/gambeson/light
	bruise_padding = WW2_BRUISE_PADDING_LIGHT

/obj/item/clothing/suit/roguetown/armor/gambeson/explorer // a jacket
	bruise_padding = WW2_BRUISE_PADDING_LIGHT

// The same for the head, worn under a helmet.

/obj/item/clothing/neck/roguetown/coif/padded
	bruise_padding = WW2_BRUISE_PADDING

/obj/item/clothing/neck/roguetown/coif/heavypadding
	bruise_padding = WW2_BRUISE_PADDING_HEAVY

/obj/item/clothing/head/roguetown/paddedcap
	bruise_padding = WW2_BRUISE_PADDING_LIGHT

/// The best padding worn over this body part. Torn padding doesn't help.
/mob/living/proc/get_bruise_padding(def_zone)
	return 0

/mob/living/carbon/human/get_bruise_padding(def_zone)
	. = 0
	if(def_zone == BODY_ZONE_TAUR)
		def_zone = BODY_ZONE_L_LEG
	for(var/obj/item/clothing/worn in list(wear_shirt, wear_armor, wear_neck, head, wear_mask))
		if(worn.bruise_padding <= . || !zone2covered(def_zone, worn.body_parts_covered_dynamic))
			continue
		if(worn.max_integrity && (worn.obj_integrity <= 0 || worn.obj_broken))
			continue
		. = worn.bruise_padding
