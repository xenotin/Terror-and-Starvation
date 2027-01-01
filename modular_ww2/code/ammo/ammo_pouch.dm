// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/// A satchel is 3 by 4. This is one row larger, but takes nothing except ammunition.
/datum/component/storage/concrete/roguetown/ammo_pouch
	screen_max_rows = 5
	screen_max_columns = 3
	max_w_class = WEIGHT_CLASS_NORMAL

/datum/component/storage/concrete/roguetown/ammo_pouch/New(datum/P, ...)
	. = ..()
	set_holdable(list(
		/obj/item/ammo_box/modern,
		/obj/item/ammo_box/magazine/modern,
		/obj/item/ammo_casing/modern,
	))

/obj/item/storage/belt/rogue/pouch/ammo
	name = "ammo pouch"
	desc = "A leather ammunition bag that straps to a belt. It has room for a good deal of ammunition, and nothing else."
	icon = 'modular_ww2/icons/ammo_pouch.dmi'
	icon_state = "strapbag"
	slot_flags = ITEM_SLOT_HIP
	component_type = /datum/component/storage/concrete/roguetown/ammo_pouch

/obj/item/storage/belt/rogue/pouch/ammo/update_icon_state()
	return

/// There is no worn sprite for it, so it borrows the ordinary pouch's.
/obj/item/storage/belt/rogue/pouch/ammo/build_worn_icon(default_layer, default_icon_file, isinhands, femaleuniform, override_state, female, customi, sleeveindex, boobed_overlay, icon/clip_mask)
	if(!isinhands)
		override_state = "pouch"
	return ..()

/// A tin of one kind of ammunition, sold by the GOLDFACE and sent to the Royal Armory. Too bulky to wear or to put in a bag.
/datum/component/storage/concrete/roguetown/ammo_pouch/box
	screen_max_rows = 4
	screen_max_columns = 4

/obj/item/storage/belt/rogue/pouch/ammo/box
	name = "ammo box"
	desc = "A green tin full of ammunition. It is too heavy to wear."
	icon_state = "ammobox"
	slot_flags = NONE
	w_class = WEIGHT_CLASS_BULKY
	sewrepair = FALSE
	salvage_result = null
	component_type = /datum/component/storage/concrete/roguetown/ammo_pouch/box
	/// What it is packed with, and how many.
	var/packed_type
	var/packed_amount = 0

/obj/item/storage/belt/rogue/pouch/ammo/box/PopulateContents()
	. = ..()
	for(var/i in 1 to packed_amount)
		var/obj/item/ammo = new packed_type(loc)
		if(!SEND_SIGNAL(src, COMSIG_TRY_STORAGE_INSERT, ammo, null, TRUE, TRUE))
			qdel(ammo)

/// The stamp goes on the ammunition inside.
/obj/item/storage/belt/rogue/pouch/ammo/box/set_crown_stamp(stamped)
	for(var/obj/item/ammo in src)
		ammo.set_crown_stamp(stamped)

// ---------- Ammo belts and rigs, worn in the belt slot or the cloak slot, one at a time. Sprites by Chermaity.

/// An ordinary belt is 3 by 2, and an ammo pouch is 5 by 3.
/datum/component/storage/concrete/roguetown/ammo_pouch/belt
	screen_max_rows = 5
	screen_max_columns = 6

/datum/component/storage/concrete/roguetown/ammo_pouch/belt/rig
	screen_max_rows = 6
	screen_max_columns = 7

/obj/item/storage/belt/rogue/leather/ammo
	name = "cartridge belt"
	desc = "A wide red-brown belt ringed with buttoned pouches. They take magazines, clips, shells and loose rounds, and nothing else."
	icon = 'modular_ww2/icons/ammo_belts.dmi'
	mob_overlay_icon = 'modular_ww2/icons/ammo_belts_onmob.dmi'
	icon_state = "cartridge_belt"
	item_state = "cartridge_belt"
	dropshrink = null
	slot_flags = ITEM_SLOT_BELT|ITEM_SLOT_CLOAK
	w_class = WEIGHT_CLASS_BULKY // so that a full one can't be packed inside a bag
	sellprice = 20
	salvage_amount = 1
	salvage_result = /obj/item/natural/hide/cured
	component_type = /datum/component/storage/concrete/roguetown/ammo_pouch/belt

/// Goes over whatever armor is worn, like a slung gun. See guns/_base.dm.
/obj/item/storage/belt/rogue/leather/ammo/slings_in_cloak_slot()
	return TRUE

/obj/item/storage/belt/rogue/leather/ammo/examine(mob/user)
	. = ..()
	. += span_notice("It can be worn as a belt, or over an ordinary belt in the cloak slot. I can only wear one of these.")

/mob/living/carbon/human/can_equip(obj/item/I, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	if((slot == SLOT_BELT || slot == SLOT_CLOAK) && istype(I, /obj/item/storage/belt/rogue/leather/ammo))
		var/obj/item/other_slot = (slot == SLOT_BELT) ? cloak : belt
		if(istype(other_slot, /obj/item/storage/belt/rogue/leather/ammo))
			if(!disable_warning)
				to_chat(src, span_warning("I'm already wearing [other_slot]. I can only wear one of these."))
			return FALSE
	return ..()

/obj/item/storage/belt/rogue/leather/ammo/olive
	name = "olive cartridge belt"
	desc = "A belt of olive canvas with brass ends and flat pouches sewn along the inside. They take magazines, clips, shells and loose rounds, and nothing else."
	icon_state = "olive_belt"
	item_state = "olive_belt"

/obj/item/storage/belt/rogue/leather/ammo/bandolier
	name = "bandolier"
	desc = "A tan strap of fat pouches, slung from shoulder to hip. They take magazines, clips, shells and loose rounds, and nothing else."
	icon_state = "bandolier"
	item_state = "bandolier"

/obj/item/storage/belt/rogue/leather/ammo/rig
	name = "pouched harness"
	desc = "Brown belt and braces hung with pouches. They take magazines, clips, shells and loose rounds, and nothing else. It holds more than a cartridge belt."
	icon_state = "harness"
	item_state = "harness"
	sellprice = 30
	salvage_amount = 2
	component_type = /datum/component/storage/concrete/roguetown/ammo_pouch/belt/rig

/obj/item/storage/belt/rogue/leather/ammo/rig/teal
	name = "teal ammunition vest"
	desc = "A vest of stuffed pouches, dyed in the teal of the city guard. They take magazines, clips, shells and loose rounds, and nothing else. It holds more than a cartridge belt."
	icon_state = "teal_vest"
	item_state = "teal_vest"

/obj/item/storage/belt/rogue/leather/ammo/rig/olive
	name = "olive webbing"
	desc = "Canvas webbing with pouches on the chest and at the hips. They take magazines, clips, shells and loose rounds, and nothing else. It holds more than a cartridge belt."
	icon_state = "olive_webbing"
	item_state = "olive_webbing"

/obj/item/storage/belt/rogue/leather/ammo/rig/assault
	name = "assault harness"
	desc = "Dark red leather, laced tight across the chest so that nothing rattles on the way over the wall. Its pouches take magazines, clips, shells and loose rounds, and nothing else. It holds more than a cartridge belt."
	icon_state = "assault_harness"
	item_state = "assault_harness"

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt
	name = "cartridge belt"
	result = /obj/item/storage/belt/rogue/leather/ammo
	reqs = list(/obj/item/natural/hide/cured = 2,
				/obj/item/natural/fibers = 1)
	craftdiff = 2
	display_category = ITEM_CAT_GARMENT_COMMON

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/olive
	name = "olive cartridge belt"
	result = /obj/item/storage/belt/rogue/leather/ammo/olive

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/bandolier
	name = "bandolier"
	result = /obj/item/storage/belt/rogue/leather/ammo/bandolier

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/rig
	name = "pouched harness"
	result = /obj/item/storage/belt/rogue/leather/ammo/rig
	reqs = list(/obj/item/natural/hide/cured = 3,
				/obj/item/natural/fibers = 2)
	craftdiff = 3

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/rig/teal
	name = "teal ammunition vest"
	result = /obj/item/storage/belt/rogue/leather/ammo/rig/teal

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/rig/olive
	name = "olive webbing"
	result = /obj/item/storage/belt/rogue/leather/ammo/rig/olive

/datum/crafting_recipe/roguetown/leather/ww2_ammo_belt/rig/assault
	name = "assault harness"
	result = /obj/item/storage/belt/rogue/leather/ammo/rig/assault
