// People and creatures without a player behind them: more health, and a chance of metal armor for those who ambush or blockade.

/// How much more a humanlike NPC can take than a player. Applies to limb damage, bleeding, poison and suffocation.
#define WW2_NPC_HEALTH_MULT 1.2

/// Chance for each raider to wear iron. Whoever gets neither this nor steel keeps what they came with, mostly leather.
GLOBAL_VAR_INIT(raider_iron_pct, 35)
/// Chance for each raider to wear steel.
GLOBAL_VAR_INIT(raider_steel_pct, 15)

/mob/living/carbon/proc/get_npc_health_mult()
	return 1

/mob/living/carbon/human/get_npc_health_mult()
	if(mind || (initial(mode) == NPC_AI_OFF && !initial(aggressive)))
		return 1
	return WW2_NPC_HEALTH_MULT

/// Slot = list(chance that this piece is included, iron versions, steel versions).
/// Nothing here is heavy armor, or limited to some races.
GLOBAL_LIST_INIT(ww2_raider_armor, list(
	"[SLOT_ARMOR]" = list(100, list(
		/obj/item/clothing/suit/roguetown/armor/chainmail/iron,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron,
		/obj/item/clothing/suit/roguetown/armor/plate/scale/iron,
	), list(
		/obj/item/clothing/suit/roguetown/armor/chainmail,
		/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk,
		/obj/item/clothing/suit/roguetown/armor/plate/scale,
	)),
	"[SLOT_HEAD]" = list(80, list(
		/obj/item/clothing/head/roguetown/helmet/skullcap,
		/obj/item/clothing/head/roguetown/helmet/kettle/iron,
		/obj/item/clothing/head/roguetown/helmet/nasal/iron,
		/obj/item/clothing/head/roguetown/helmet/sallet/iron,
	), list(
		/obj/item/clothing/head/roguetown/helmet/kettle,
		/obj/item/clothing/head/roguetown/helmet/nasal,
		/obj/item/clothing/head/roguetown/helmet/sallet,
	)),
	"[SLOT_NECK]" = list(50, list(
		/obj/item/clothing/neck/roguetown/gorget,
	), list(
		/obj/item/clothing/neck/roguetown/gorget/steel,
	)),
	"[SLOT_GLOVES]" = list(50, list(
		/obj/item/clothing/gloves/roguetown/chain/iron,
	), list(
		/obj/item/clothing/gloves/roguetown/chain,
	)),
	"[SLOT_WRISTS]" = list(50, list(
		/obj/item/clothing/wrists/roguetown/bracers/iron,
	), list(
		/obj/item/clothing/wrists/roguetown/bracers,
	)),
	"[SLOT_PANTS]" = list(50, list(
		/obj/item/clothing/under/roguetown/chainlegs/iron,
	), list(
		/obj/item/clothing/under/roguetown/chainlegs,
	)),
))

/// Called for everyone who spawns in an ambush or a blockade. Their outfit comes a second after they do.
/mob/living/carbon/human/proc/roll_raider_armor()
	if(is_type_in_typecache(src, GLOB.ww2_gunless_ambushers)) // skeletons, deadites and goblins have armor of their own
		return
	var/roll = rand(1, 100)
	if(roll <= GLOB.raider_steel_pct)
		addtimer(CALLBACK(src, PROC_REF(wear_raider_armor), TRUE), 1.5 SECONDS)
	else if(roll <= GLOB.raider_steel_pct + GLOB.raider_iron_pct)
		addtimer(CALLBACK(src, PROC_REF(wear_raider_armor), FALSE), 1.5 SECONDS)

/mob/living/carbon/human/proc/wear_raider_armor(steel)
	if(QDELETED(src) || stat == DEAD)
		return
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	for(var/slot_text in GLOB.ww2_raider_armor)
		var/list/choices = GLOB.ww2_raider_armor[slot_text]
		if(!prob(choices[1]))
			continue
		var/list/pieces = steel ? choices[3] : choices[2]
		swap_raider_armor(text2num(slot_text), pick(pieces))

/// Trades what is worn in this slot for the new piece, unless it was already as good.
/mob/living/carbon/human/proc/swap_raider_armor(slot, new_type)
	var/obj/item/clothing/worn = get_item_by_slot(slot)
	if(worn && (!istype(worn) || HAS_TRAIT(worn, TRAIT_NODROP)))
		return
	var/obj/item/clothing/new_piece = new new_type(src)
	if(worn && worn.get_ballistic_rating() >= new_piece.get_ballistic_rating())
		qdel(new_piece)
		return
	if(worn && !temporarilyRemoveItemFromInventory(worn, TRUE))
		qdel(new_piece)
		return
	if(equip_to_slot_if_possible(new_piece, slot, FALSE, TRUE, TRUE, TRUE, TRUE))
		qdel(worn)
		return
	qdel(new_piece)
	if(worn && !equip_to_slot_if_possible(worn, slot, FALSE, TRUE, TRUE, TRUE, TRUE))
		qdel(worn)

#undef WW2_NPC_HEALTH_MULT
