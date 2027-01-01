// The Changeling class, chosen under Wretch.

/datum/advclass/wretch/changeling
	name = "Changeling"
	tutorial = "You are not a person. You are something that ate one. The face you wear was theirs, and so were the clothes. Somebody saw what you did, and now there is a price on that face. No matter. There are plenty of others."
	extra_context = "Steal faces with Absorb DNA, and spend 10 genetic points on powers in the Cellular Emporium."
	allowed_sexes = list(MALE, FEMALE)
	allowed_races = RACES_NO_CONSTRUCT
	outfit = /datum/outfit/job/roguetown/wretch/changeling
	class_select_category = CLASS_CAT_ACCURSED
	category_tags = list(CTAG_WRETCH)
	maximum_possible_slots = 2
	traits_applied = list(TRAIT_STEELHEARTED, TRAIT_NASTY_EATER)
	// their strength is in their powers, so they are only a little better than ordinary people
	subclass_stats = list(
		STATKEY_STR = 1,
		STATKEY_CON = 1,
		STATKEY_WIL = 1,
	)
	subclass_skills = list(
		/datum/skill/combat/unarmed = SKILL_LEVEL_JOURNEYMAN, // the arm blade uses this
		/datum/skill/combat/wrestling = SKILL_LEVEL_EXPERT, // feeding needs a good grip
		/datum/skill/combat/shields = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/knives = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/climbing = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/stealing = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
	)

/datum/outfit/job/roguetown/wretch/changeling/pre_equip(mob/living/carbon/human/H)
	..()
	shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/brown
	pants = /obj/item/clothing/under/roguetown/tights
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	cloak = /obj/item/clothing/cloak/raincloak/brown
	belt = /obj/item/storage/belt/rogue/leather/rope
	backl = /obj/item/storage/backpack/rogue/satchel
	beltl = /obj/item/storage/belt/rogue/pouch/coins/poor
	backpack_contents = list(
		/obj/item/rogueweapon/huntingknife = 1,
		/obj/item/flashlight/flare/torch = 1,
	)
	if(!H.mind)
		return
	H.set_blindness(0)
	wretch_select_bounty(H)

/// Comes after the clothes, so that our first shape remembers them.
/datum/advclass/wretch/changeling/post_equip(mob/living/carbon/human/H)
	. = ..()
	if(H?.mind && !H.mind.has_antag_datum(/datum/antagonist/changeling))
		H.mind.add_antag_datum(/datum/antagonist/changeling)
