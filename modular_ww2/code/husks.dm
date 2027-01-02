// What is left of somebody whom a changeling has drained: grey, shriveled skin over the bones, with raw patches.
// Before this, a husk's body was invisible. Every body shape has its own sprites in modular_ww2/icons/husks.dmi, named after the sheet they were made from.

/// Body sheet = what its husk sprites are called.
GLOBAL_LIST_INIT(husk_body_names, list(
	'icons/mob/species/anthro_small_femalea.dmi' = "small_fa",
	'icons/mob/species/anthro_small_male.dmi' = "small_m",
	'icons/mob/species/anthro_small_malea.dmi' = "small_ma",
	'icons/mob/species/moth_female.dmi' = "moth_f",
	'icons/mob/species/moth_male.dmi' = "moth_m",
	'icons/roguetown/mob/bodies/f/fcom.dmi' = "fcom",
	'icons/roguetown/mob/bodies/f/fd.dmi' = "fd",
	'icons/roguetown/mob/bodies/f/fm.dmi' = "fm",
	'icons/roguetown/mob/bodies/f/fma.dmi' = "fma",
	'icons/roguetown/mob/bodies/f/ft_muscular.dmi' = "ft_muscular",
	'icons/roguetown/mob/bodies/f/harpy.dmi' = "harpy_f",
	'icons/roguetown/mob/bodies/m/harpy.dmi' = "harpy_m",
	'icons/roguetown/mob/bodies/m/mcom.dmi' = "mcom",
	'icons/roguetown/mob/bodies/m/md.dmi' = "md",
	'icons/roguetown/mob/bodies/m/mem.dmi' = "mem",
	'icons/roguetown/mob/bodies/m/met.dmi' = "met",
	'icons/roguetown/mob/bodies/m/mgn.dmi' = "mgn",
	'icons/roguetown/mob/bodies/m/mt.dmi' = "mt",
	'icons/roguetown/mob/bodies/m/mt_muscular.dmi' = "mt_muscular",
	'icons/roguetown/mob/bodies/m/mta.dmi' = "mta",
))

/// Drains most of the color from tails, ears, horns and the like.
#define HUSK_TINT list(0.22,0.21,0.2, 0.42,0.4,0.37, 0.08,0.08,0.07)

/// Whether this part should be drawn as a husk's. Bare bones and prosthetics look the same as ever.
/obj/item/bodypart/proc/is_husked()
	return species_id == "husk" && is_organic_limb() && !skeletonized

/// The start of this part's icon state in husks.dmi.
/obj/item/bodypart/proc/get_husk_body_name()
	return GLOB.husk_body_names[species_icon] || (body_gender == FEMALE ? "fm" : "mt")

/// Eyes, hair and the rest of the soft parts are gone. Returns the sprites of an organ that is still there, in the husk's colors.
/obj/item/bodypart/proc/get_husked_organ_overlays(obj/item/organ/organ)
	var/static/list/lasting_slots = list(
		ORGAN_SLOT_EARS,
		ORGAN_SLOT_TAIL,
		ORGAN_SLOT_TAIL_FEATURE,
		ORGAN_SLOT_SNOUT,
		ORGAN_SLOT_HORNS,
		ORGAN_SLOT_TUSKS,
		ORGAN_SLOT_ANTENNAS,
		ORGAN_SLOT_FRILLS,
		ORGAN_SLOT_WINGS,
		ORGAN_SLOT_HEAD_FEATURE,
		ORGAN_SLOT_NECK_FEATURE,
		ORGAN_SLOT_BACK_FEATURE,
	)
	if(!(organ.slot in lasting_slots))
		return
	var/overlays = organ.get_bodypart_overlay(src)
	if(!overlays)
		return
	var/list/tinted = islist(overlays) ? overlays : list(overlays)
	for(var/mutable_appearance/overlay in tinted)
		overlay.color = HUSK_TINT
	return tinted

#undef HUSK_TINT
