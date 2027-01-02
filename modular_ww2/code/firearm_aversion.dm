// Who can't use firearms: mages, pugilists, and Graggar's Anointed while they wear his plate. Bows, crossbows and slings are still fine.
// To a mage, a firearm is an inhibitor: none of their arcyne spells work with one anywhere on them.

/// Worn: the wearer can't bring themself to use a firearm.
/obj/item/clothing
	var/spurns_firearms = FALSE

/// Templars stand apart from all of this, whatever they were trained in.
/mob/living/proc/is_templar()
	return job == "Templar" || mind?.assigned_role == "Templar"

/// Studied magic, whether by class or by virtue.
/mob/living/proc/is_arcyne_trained()
	return HAS_TRAIT(src, TRAIT_ARCYNE) && !is_templar()

/// Expert Pugilists. What the Dungeoneer feels among his cells doesn't count, as he comes with a gun.
/mob/living/proc/is_trained_pugilist()
	return HAS_TRAIT_NOT_FROM(src, TRAIT_CIVILIZEDBARBARIAN, TRAIT_STATUS_EFFECT("dungeoneerbuff")) && !is_templar()

/// Why we can't use a firearm, or null if we can.
/mob/living/carbon/human/proc/get_firearm_aversion()
	if(is_arcyne_trained())
		return "The cold workings of this thing smother the arcyne in me. My fingers go numb on the trigger!"
	if(is_trained_pugilist())
		return "My fists are my weapon. I loathe this thing, and will not fire it!"
	for(var/obj/item/clothing/worn in get_equipped_items())
		if(worn.spurns_firearms)
			return "Graggar's plate will not suffer a coward's weapon! It holds my hand fast!"

/// Some firearm on us, in hand or stowed away.
/mob/living/proc/get_carried_firearm()
	for(var/obj/item/gun/carried in GetAllContents())
		if(carried.is_firearm())
			return carried

/// TRUE if a firearm on this mage chokes the spell.
/mob/living/proc/is_magic_inhibited(associated_skill, feedback = TRUE)
	if(!feedback || !is_arcyne_trained() || !ispath(associated_skill, /datum/skill/magic/arcane)) // without feedback, it is only the button asking, and it asks often
		return FALSE
	var/obj/item/gun/inhibitor = get_carried_firearm()
	if(!inhibitor)
		return FALSE
	balloon_alert(src, "my firearm smothers the spell!")
	to_chat(src, span_warning("I reach for the arcyne, and [inhibitor] drinks it away. I can't cast with a firearm on me, not even a stowed one!"))
	return TRUE

/// Told once, as they arrive.
/mob/living/carbon/human/proc/explain_firearm_aversion()
	if(is_arcyne_trained())
		to_chat(src, span_notice("Firearms are inhibitors to a mage. I can't fire one, and no arcyne spell of mine works while I carry one, in hand or stowed."))
	if(is_trained_pugilist())
		add_verb(src, /mob/living/carbon/human/proc/recall_teachings)
		to_chat(src, span_notice("I know the Sleeping Carp, and won't use firearms. To remember the basics, see the Sleeping Carp tab."))

// ---------- Graggar's plate. No bullet gets through it, but each wears it down.

#define GRAGGAR_PLATE(path) ##path { stops_all_bullets = TRUE; spurns_firearms = TRUE; }

GRAGGAR_PLATE(/obj/item/clothing/head/roguetown/helmet/heavy/graggar)
GRAGGAR_PLATE(/obj/item/clothing/mask/rogue/facemask/steel/graggar)
GRAGGAR_PLATE(/obj/item/clothing/neck/roguetown/gorget/steel/graggar)
GRAGGAR_PLATE(/obj/item/clothing/suit/roguetown/armor/plate/fluted/graggar)
GRAGGAR_PLATE(/obj/item/clothing/suit/roguetown/armor/plate/full/graggar)
GRAGGAR_PLATE(/obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/graggar)
GRAGGAR_PLATE(/obj/item/clothing/gloves/roguetown/plate/graggar)
GRAGGAR_PLATE(/obj/item/clothing/wrists/roguetown/bracers/graggar)
GRAGGAR_PLATE(/obj/item/clothing/under/roguetown/platelegs/graggar)
GRAGGAR_PLATE(/obj/item/clothing/shoes/roguetown/boots/armor/graggar)

#undef GRAGGAR_PLATE
