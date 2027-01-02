// What padding does under armor, and mail against buckshot and fragments. Tuning is in code/__DEFINES/ww2_firearms.dm.
// Pieces picked in the character creator's loadout menu are cosmetic reproductions and get none of this.

/obj/item/clothing
	/// Share of the bruise from a stopped bullet that this takes away, from 0 to 1. Layers don't add up, the best one counts.
	var/bruise_padding = 0
	/// Share of the damage this takes off a bullet that got through better armor over it, from 0 to 1. The best one counts.
	var/bullet_softening = 0
	/// Ballistic rating of this piece as a loadout reproduction, if that differs from the real thing.
	var/reproduction_rating

/obj/item/clothing/suit/roguetown/armor/gambeson
	bruise_padding = WW2_BRUISE_PADDING
	bullet_softening = WW2_SOFTENING

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	bruise_padding = WW2_BRUISE_PADDING_HEAVY
	bullet_softening = WW2_SOFTENING_HEAVY

/obj/item/clothing/suit/roguetown/armor/gambeson/light
	bruise_padding = WW2_BRUISE_PADDING_LIGHT
	bullet_softening = WW2_SOFTENING_LIGHT

/obj/item/clothing/suit/roguetown/armor/gambeson/explorer // a jacket
	bruise_padding = WW2_BRUISE_PADDING_LIGHT
	bullet_softening = WW2_SOFTENING_LIGHT

/obj/item/clothing/suit/roguetown/armor/gambeson/lord/heavy
	bruise_padding = WW2_BRUISE_PADDING_HEAVY
	bullet_softening = WW2_SOFTENING_HEAVY

/obj/item/clothing/suit/roguetown/armor/gambeson/lord/light
	bruise_padding = WW2_BRUISE_PADDING_LIGHT
	bullet_softening = WW2_SOFTENING_LIGHT

// The same for the head, worn under a helmet.

/obj/item/clothing/neck/roguetown/coif
	bruise_padding = WW2_BRUISE_PADDING_LIGHT
	bullet_softening = WW2_SOFTENING_LIGHT

/obj/item/clothing/neck/roguetown/coif/padded
	bruise_padding = WW2_BRUISE_PADDING
	bullet_softening = WW2_SOFTENING

/obj/item/clothing/neck/roguetown/coif/heavypadding
	bruise_padding = WW2_BRUISE_PADDING_HEAVY
	bullet_softening = WW2_SOFTENING_HEAVY

/obj/item/clothing/head/roguetown/paddedcap
	bruise_padding = WW2_BRUISE_PADDING_LIGHT

// Mail catches buckshot and fragments better than it does bullets. Top-tier mail stops them anyway.

/obj/item/clothing/suit/roguetown/armor/chainmail
	fragment_rating_bonus = WW2_MAIL_FRAGMENT_BONUS

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/graggar
	fragment_rating_bonus = 0

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/matthios
	fragment_rating_bonus = 0

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/zizo
	fragment_rating_bonus = 0

/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/timesoldier // not mail
	fragment_rating_bonus = 0

/obj/item/clothing/under/roguetown/chainlegs
	fragment_rating_bonus = WW2_MAIL_FRAGMENT_BONUS

/obj/item/clothing/neck/roguetown/chaincoif
	fragment_rating_bonus = WW2_MAIL_FRAGMENT_BONUS

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios
	fragment_rating_bonus = 0

/// Together with their rating of 28, just enough to stop buckshot.
/obj/item/clothing/head/roguetown/helmet/leather
	fragment_rating_bonus = 2

/// Called on anything fetched from the loadout menu, which is only a reproduction.
/obj/item/clothing/proc/lose_ballistic_perks()
	bruise_padding = 0
	bullet_softening = 0
	fragment_rating_bonus = 0
	is_reproduction = TRUE
	if(!isnull(reproduction_rating))
		ballistic_rating = reproduction_rating

/// This is worn over the body part and isn't torn.
/obj/item/clothing/proc/pads_zone(def_zone)
	if(!zone2covered(def_zone, body_parts_covered_dynamic))
		return FALSE
	return !max_integrity || (obj_integrity > 0 && !obj_broken)

/// The best padding worn over this body part. Torn padding doesn't help.
/mob/living/proc/get_bruise_padding(def_zone)
	return 0

/mob/living/carbon/human/get_bruise_padding(def_zone)
	. = 0
	if(def_zone == BODY_ZONE_TAUR)
		def_zone = BODY_ZONE_L_LEG
	for(var/obj/item/clothing/worn in list(wear_shirt, wear_armor, wear_neck, head, wear_mask))
		if(worn.bruise_padding > . && worn.pads_zone(def_zone))
			. = worn.bruise_padding

/// How much the padding under struck_armor softens a bullet that gets through it. Padding that is the best armor there has nothing over it.
/mob/living/carbon/human/proc/get_bullet_softening(def_zone, obj/item/clothing/struck_armor)
	. = 0
	for(var/obj/item/clothing/worn in list(wear_shirt, wear_armor, wear_neck, head, wear_mask))
		if(worn != struck_armor && worn.bullet_softening > . && worn.pads_zone(def_zone))
			. = worn.bullet_softening
