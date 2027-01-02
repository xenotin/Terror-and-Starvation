// Verevolves against guns: a hide that stops a 7.62mmR round, limbs that take more, and no idea what a firearm is for.
// The hide's ballistic rating is in code/armor/ratings.dm.

/obj/item/clothing/suit/roguetown/armor/skin_armor/werewolf_skin
	max_integrity = 550 * ARMOR_INT_MULT // the same increase as all other armor got

/mob/living/carbon/human/species/werewolf/get_npc_health_mult()
	return WW2_WEREVOLF_LIMB_MULT

/mob/living/carbon/human/species/werewolf/get_firearm_aversion()
	return "Huh?"

/// Working the action, clearing a jam and so on.
/mob/living/carbon/human/species/werewolf/execute_mode()
	var/obj/item/gun/held = get_active_held_item()
	if(istype(held) && held.is_firearm())
		to_chat(src, span_warning("Huh?"))
		return
	return ..()
