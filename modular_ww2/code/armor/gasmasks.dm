// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.
// Unlike Temperance's, these keep out every kind of smoke and gas.

/obj/item/clothing/mask/rogue/gasmask
	name = "gas mask"
	desc = "Rubber, leather and a tin of charcoal. Gas and smoke can't be breathed in through it, and neither can the smell of the dead. It is hard to see behind you."
	icon = 'modular_ww2/icons/gasmasks.dmi'
	mob_overlay_icon = 'modular_ww2/icons/gasmasks_onmob.dmi'
	icon_state = "redmask"
	body_parts_covered = NECK|MOUTH|FACE|EYES
	slot_flags = ITEM_SLOT_MASK
	flags_inv = HIDESNOUT|HIDEEARS|HIDEHAIR|HIDEFACIALHAIR
	clothing_flags = BLOCK_GAS_SMOKE_EFFECT
	block2add = FOV_BEHIND
	sewrepair = TRUE
	sellprice = 25
	equip_sound = 'modular_ww2/sound/gasmask/gasmask_on.ogg'
	var/worn = FALSE
	/// Heard from the wearer every few breaths.
	var/list/breath_sounds = list('modular_ww2/sound/gasmask/ris1.ogg', 'modular_ww2/sound/gasmask/ris2.ogg', 'modular_ww2/sound/gasmask/ris3.ogg', 'modular_ww2/sound/gasmask/ris4.ogg', 'modular_ww2/sound/gasmask/ris5.ogg', 'modular_ww2/sound/gasmask/ris6.ogg', 'modular_ww2/sound/gasmask/ris7.ogg', 'modular_ww2/sound/gasmask/ris8.ogg', 'modular_ww2/sound/gasmask/ris9.ogg', 'modular_ww2/sound/gasmask/ris10.ogg', 'modular_ww2/sound/gasmask/ris11.ogg')

/obj/item/clothing/mask/rogue/gasmask/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(!istype(user) || user.wear_mask != src)
		return
	ADD_TRAIT(user, TRAIT_NOSTINK, "ww2_gasmask")
	worn = TRUE

/obj/item/clothing/mask/rogue/gasmask/dropped(mob/user)
	. = ..()
	if(!worn)
		return
	REMOVE_TRAIT(user, TRAIT_NOSTINK, "ww2_gasmask")
	playsound(user, 'modular_ww2/sound/gasmask/gasmask_off.ogg', 80)
	worn = FALSE

/obj/item/clothing/mask/rogue/gasmask/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Keeps out all smoke and gas, from grenades and spells alike.")

/obj/effect/particle_effect/smoke/smoke_mob(mob/living/carbon/C)
	if(istype(C) && istype(C.wear_mask, /obj/item/clothing/mask/rogue/gasmask))
		return FALSE
	return ..()

/// Clouds of chemicals skip the check above.
/obj/effect/particle_effect/smoke/chem/smoke_mob(mob/living/carbon/M)
	if(istype(M) && istype(M.wear_mask, /obj/item/clothing/mask/rogue/gasmask))
		return FALSE
	return ..()

/mob/living/carbon/human/handle_gas_mask_sound()
	var/obj/item/clothing/mask/rogue/gasmask/gas_mask = wear_mask
	if(!istype(gas_mask))
		return ..()
	if(stat == DEAD || HAS_TRAIT(src, TRAIT_NOBREATH) || !length(gas_mask.breath_sounds))
		return
	breathe_tick++
	if(breathe_tick < rand(3, 5))
		return
	breathe_tick = 0
	playsound(src, pick(gas_mask.breath_sounds), 90, FALSE, 4)

// ---------- Hooded: the breathing above

/obj/item/clothing/mask/rogue/gasmask/hooded
	name = "hooded gas mask"
	desc = "An olive hood with a mask sewn into it, tucked under the collar so that nothing creeps in. Made by the crate for the keep's men-at-arms."

/obj/item/clothing/mask/rogue/gasmask/commandant
	name = "commandant's gas mask"
	desc = "A black hood with a long tube running down the chest. Made by hand, for somebody who could pay for it."
	icon_state = "commandant"
	sellprice = 50

// ---------- Tubed: a rattling breath

/obj/item/clothing/mask/rogue/gasmask/tubed
	name = "tubed gas mask"
	desc = "Brown leather over the whole head, with a fat filter that hangs off the jaw. Wardens wear it into the smoke of a burning treeline."
	icon_state = "fullgas"
	breath_sounds = list('modular_ww2/sound/gasmask/per1.ogg', 'modular_ww2/sound/gasmask/per2.ogg', 'modular_ww2/sound/gasmask/per3.ogg', 'modular_ww2/sound/gasmask/per4.ogg', 'modular_ww2/sound/gasmask/per5.ogg', 'modular_ww2/sound/gasmask/per6.ogg', 'modular_ww2/sound/gasmask/per7.ogg', 'modular_ww2/sound/gasmask/per8.ogg', 'modular_ww2/sound/gasmask/per9.ogg', 'modular_ww2/sound/gasmask/per10.ogg', 'modular_ww2/sound/gasmask/per11.ogg')

/obj/item/clothing/mask/rogue/gasmask/tubed/strapped
	name = "strapped gas mask"
	desc = "The same leather mask without the hood, held on by two straps. Lighter, and it leaves the ears free to listen."
	icon_state = "strapmask"
	flags_inv = HIDESNOUT|HIDEFACIALHAIR

/obj/item/clothing/mask/rogue/gasmask/tubed/half
	name = "filter scarf"
	desc = "A dark cloth half-mask with a small filter behind it. It leaves the eyes bare, but it will keep you breathing."
	icon_state = "halfmask"
	flags_inv = HIDESNOUT|HIDEFACIALHAIR
	body_parts_covered = NECK|MOUTH
	block2add = null

/obj/item/clothing/mask/rogue/gasmask/tubed/envoy
	name = "envoy's gas mask"
	desc = "A short blue mask on red straps, with its filters built in and no tube to grab. Made for talks held somewhere unpleasant."
	icon_state = "envoy"
	sellprice = 50

// ---------- The rest

/obj/item/clothing/mask/rogue/gasmask/old
	name = "watchman's gas mask"
	desc = "Blue rubber, yellow glass and a hose that ends in a box of charcoal. An old pattern, but the city guard has a great many of them."
	icon_state = "EB_gasmask"
	flags_inv = HIDESNOUT|HIDEFACIALHAIR

/obj/item/clothing/mask/rogue/gasmask/safety
	name = "confessional gas mask"
	desc = "A black hood with a hose, sealed at the neck with wax. The Inquisition issues it for cellars, and for what it burns in them."
	icon_state = "sgmask"
	breath_sounds = list('modular_ww2/sound/gasmask/sg1.ogg', 'modular_ww2/sound/gasmask/sg2.ogg')

/obj/item/clothing/mask/rogue/gasmask/grand
	name = "grandmaster's gas mask"
	desc = "A black hood with a gilded filter and a long tube. Whoever wore it first breathed slowly, and expected others to wait."
	icon_state = "grandmask"
	breath_sounds = list('modular_ww2/sound/gasmask/grand1.ogg', 'modular_ww2/sound/gasmask/grand2.ogg')
	sellprice = 50

/obj/item/clothing/mask/rogue/gasmask/beaked
	name = "beaked gas mask"
	desc = "A pale beak packed with herbs blessed by Pestra. It has no filter at all, and it works anyway, which the temple takes as proof."
	icon_state = "feldmask"
