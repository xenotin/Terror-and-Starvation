// Sacrificial armor: some melee protection given up for protection from firearms. Sprites by Chermaity.
// Plated pieces are sacrificial. Whatever is drawn as leather or padding is the ordinary toiler's gear below.
// Three full sets stand in the armories of the wardens, the city guard, the temple and the inquisition.

/// Iron and steel plate both have slash and stab at DBLOCK_HEAVY and blunt at DR_LIGHT. This matches them except against thrusts.
#define ARMOR_SACRIFICIAL list("blunt" = DR_LIGHT, "slash" = DBLOCK_HEAVY, "stab" = DBLOCK_MEDIUM, "piercing" = DBLOCK_MEDIUM, "fire" = DR_LIGHT, "acid" = DR_NONE, "bullet" = DR_NONE)
// The same as steel plate, the steel heavy helmet, and steel gauntlets and boots.
#define ARMOR_INT_SACRIFICIAL_CHEST ARMOR_INT_CHEST_PLATE_STEEL
#define ARMOR_INT_SACRIFICIAL_HELMET ARMOR_INT_HELMET_HEAVY_STEEL
#define ARMOR_INT_SACRIFICIAL_SIDE ARMOR_INT_SIDE_STEEL

// ---------- Shared parents

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial
	name = "sacrificial cuirass"
	desc = "A cuirass."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = 'modular_ww2/icons/sacrificial_onmob.dmi'
	icon_state = "warden_a"
	item_state = "warden_a"
	body_parts_covered = COVERAGE_ALL_BUT_ARMFEET // bare padded sleeves. Cuirasses with pauldrons add the arms
	boobed = FALSE
	armor = ARMOR_SACRIFICIAL
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_SACRIFICIAL_CHEST
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial
	name = "sacrificial helm"
	desc = "A helm."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = null
	icon_state = "warden_a_helm"
	item_state = "warden_a_helm"
	armor = ARMOR_SACRIFICIAL
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_SACRIFICIAL_HELMET
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR
	/// Looks that the faceplate can be swapped between, if it can be.
	var/list/faceplates

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/get_mechanics_examine(mob/user)
	. = ..()
	if(length(faceplates))
		. += span_notice("Use it in hand to swap its faceplate. Every faceplate protects the same.")

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/attack_self(mob/living/user)
	. = ..()
	if(!length(faceplates) || !do_after(user, 1 SECONDS, target = src))
		return
	icon_state = next_list_item(icon_state, faceplates)
	item_state = icon_state
	update_icon()
	playsound(src, 'sound/foley/equip/equip_armor_plate.ogg', 50, TRUE)
	to_chat(user, span_notice("I swap the faceplate of [src]."))
	user.update_inv_hands()

/obj/item/clothing/gloves/roguetown/plate/sacrificial
	name = "sacrificial gauntlets"
	desc = "Grey lobstered gauntlets with red lining, cuffed high so that the wearer can shove a barrel aside. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = null
	icon_state = "grey_gloves"
	item_state = "grey_gloves"
	armor = ARMOR_SACRIFICIAL
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_SACRIFICIAL_SIDE
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR
	detail_tag = "_detail"
	detail_color = "#8a4753"

/obj/item/clothing/gloves/roguetown/plate/sacrificial/blue
	desc = "Blued gauntlets with copper rivets, broad over the knuckles. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "blue_gloves"
	item_state = "blue_gloves"
	detail_tag = null
	detail_color = null

/obj/item/clothing/shoes/roguetown/boots/armor/sacrificial
	name = "sacrificial boots"
	desc = "Grey plated boots with red lining. The soles are nailed for mud, rubble and worse. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = null
	icon_state = "grey_boots"
	item_state = "grey_boots"
	armor = ARMOR_SACRIFICIAL
	armor_class = ARMOR_CLASS_MEDIUM
	max_integrity = ARMOR_INT_SACRIFICIAL_SIDE
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR
	detail_tag = "_detail"
	detail_color = "#8a4753"

/obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/blue
	desc = "Blued plated boots with copper buckles, heavy enough to keep a door open. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "blue_boots"
	item_state = "blue_boots"
	detail_tag = null
	detail_color = null

// ---------- Cloth that the Dye Station can recolor. The detail color is the coat or scarf, the alternate one its lining or sleeves

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden
	detail_tag = "_detail"
	detail_color = "#714739"
	altdetail_tag = "_detailalt"
	altdetail_color = "#8a4753"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden
	detail_tag = "_detail"
	detail_color = "#8a4753"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch
	detail_tag = "_detail"
	detail_color = "#4a6571"

/// Draws the dyed cloth over the item's own icon. Worn sprites do this by themselves.
/obj/item/clothing/proc/draw_dyed_cloth()
	cut_overlays()
	if(get_detail_tag())
		var/mutable_appearance/cloth = mutable_appearance(icon, "[icon_state][get_detail_tag()]")
		cloth.appearance_flags = RESET_COLOR
		cloth.color = get_detail_color()
		add_overlay(cloth)
	if(get_altdetail_tag())
		var/mutable_appearance/lining = mutable_appearance(icon, "[icon_state][get_altdetail_tag()]")
		lining.appearance_flags = RESET_COLOR
		lining.color = get_altdetail_color()
		add_overlay(lining)

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/update_icon()
	draw_dyed_cloth()

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/update_icon()
	draw_dyed_cloth()

/obj/item/clothing/gloves/roguetown/plate/sacrificial/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/gloves/roguetown/plate/sacrificial/update_icon()
	draw_dyed_cloth()

/obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/Initialize(mapload)
	. = ..()
	update_icon()

/obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/update_icon()
	draw_dyed_cloth()

// ---------- The sets

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/breacher
	name = "warden's breacher plate"
	desc = "A blackened breastplate and belly plate strapped over a padded red-brown coat. Wardens wear it to go first through the door of a bandit camp, and the dents say how often the door was answered. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. Its skirts cover the groin and legs, but the arms are bare. Needs maille training."
	icon_state = "warden_a"
	item_state = "warden_a"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/breacher
	name = "warden's breacher helm"
	desc = "A wide-brimmed kettle helm over a riveted faceplate and a red neckcloth. The faceplate comes off its studs and can be swapped. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "warden_a_helm"
	item_state = "warden_a_helm"
	faceplates = list("warden_a_helm", "warden_a_helm2", "warden_a_helm3")

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/skirmisher
	name = "warden's skirmisher plate"
	desc = "A bright ribbed breastplate and broad pauldrons over a hunter's padded coat. Cut short at the hip so that a warden can still run the treeline while the Vanguard draws the fire. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "warden_b"
	item_state = "warden_b"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/skirmisher
	name = "warden's skirmisher helm"
	desc = "A rounded sallet with a slotted visor, bound at the neck with a red scarf so that friends can tell it from the dead. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "warden_b_helm"
	item_state = "warden_b_helm"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/palisade
	name = "warden's palisade plate"
	desc = "A heavy breastplate with layered pauldrons and hanging tassets over a padded coat. Built for the men who hold the palisade while everybody else falls back to the second one. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "warden_c"
	item_state = "warden_c"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/palisade
	name = "warden's palisade helm"
	desc = "A dark, peaked helm with a barred faceplate. The red cloth behind it keeps powder and cinders off the neck. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "warden_c_helm"
	item_state = "warden_c_helm"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/breaker
	name = "watchman's breaker plate"
	desc = "A deep blued breastplate over the teal padded coat of the city guard. It was ordered after the first riot in which the crowd had guns and the guard did not. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. Its skirts cover the groin and legs, but the arms are bare. Needs maille training."
	icon_state = "watch_a"
	item_state = "watch_a"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/breaker
	name = "watchman's breaker helm"
	desc = "A blued kettle helm with copper fittings and a full faceplate. The faceplate comes off its studs and can be swapped. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "watch_a_helm"
	item_state = "watch_a_helm"
	faceplates = list("watch_a_helm", "watch_a_helm2", "watch_a_helm3")

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/gatekeeper
	name = "watchman's gatekeeper plate"
	desc = "A blued breastplate with a long plackart and high pauldrons over city teal. Its wearers are stood in the gateway when it cannot be closed in time. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "watch_b"
	item_state = "watch_b"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/gatekeeper
	name = "watchman's gatekeeper helm"
	desc = "A tall visored helm of blued plate with a mustard aventail. The visor slit is narrow, on purpose. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "watch_b_helm"
	item_state = "watch_b_helm"
	detail_tag = "_detail"
	detail_color = "#a1732b"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/bulwark
	name = "watchman's bulwark plate"
	desc = "A banded, blued cuirass with square pauldrons and thick mustard sleeves. The heaviest coat the city guard owns, for the first rank up the stairs. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "watch_c"
	item_state = "watch_c"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	altdetail_tag = "_detailalt"
	altdetail_color = "#a1732b"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/bulwark
	name = "watchman's bulwark helm"
	desc = "A flared burgonet with a beaked visor and a padded skirt. Shot tends to skip off its slopes, which is good news for the wearer and poor news for his neighbours. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "watch_c_helm"
	item_state = "watch_c_helm"
	detail_tag = "_detail"
	detail_color = "#a1732b"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/temple
	name = "templar's martyr plate"
	desc = "Blued plate trimmed in gold, blessed in the name of the Ten and padded in temple brown. Templars who put it on are read their last rites beforehand, to save time. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "temple"
	item_state = "temple"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	detail_tag = "_detail"
	detail_color = "#624c25"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/temple
	name = "templar's martyr helm"
	desc = "A close visored helm with a golden brow band. A short prayer to the Ten is scratched on the inside, where only the wearer can read it. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "temple_helm"
	item_state = "temple_helm"

/obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/inquisition
	name = "inquisitor's penitent plate"
	desc = "Otavan half-plate of dull grey steel over black and red silk, with no padding coat to hide it. The Inquisition gives it to those who have asked to walk ahead of the others. PSYDON ENDURES, and so must they. This is SACRIFICIAL armor, made for shocktroops and frontliners. The plate is hardened to turn bullets and stops them better than steel, but thinly backed: it turns cuts and blows about as well as iron, and thrusts go through it. Wear it to charge the guns, not to duel. The pauldrons cover the arms, and the skirts the groin and legs. Needs maille training."
	icon_state = "inquisition"
	item_state = "inquisition"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	detail_tag = "_detail"
	detail_color = "#8a4753"

/obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/inquisition
	name = "inquisitor's penitent helm"
	desc = "An Otavan close helm, drawn to a point and pierced with a cross for the eyes. Its collar sits over a steel gorget, which is worn separately. Sacrificial armor: it stops bullets far better than steel, but thrusts go through it."
	icon_state = "inquisition_helm"
	item_state = "inquisition_helm"
	detail_tag = "_detail"
	detail_color = "#8a4753"

// ---------- Stands that hold one full set

/obj/structure/mannequin/male/sacrificial
	name = "sacrificial armor stand"
	desc = "It holds a full set of sacrificial armor with a padded gambeson, maille chausses and a gas mask, for whoever goes first. There are not many of these."
	density = FALSE // the armories are cramped, and this must not block the racks
	anchored = TRUE
	mapping_shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	mapping_pants = /obj/item/clothing/under/roguetown/chainlegs

/// An empty hand opens the list of worn pieces. Otherwise hands, feet and chest are hard to take from.
/obj/structure/mannequin/male/sacrificial/attack_hand(mob/living/user)
	if(!tipped_over && !user.get_active_held_item() && user.a_intent?.name != "punch")
		ShowInventory(user)
		return
	return ..()

/obj/structure/mannequin/male/sacrificial/StandUp(mob/living/L)
	. = ..()
	density = FALSE

/// The gauntlets are drawn in one piece, without separate sleeves.
/obj/structure/mannequin/male/sacrificial/MakeSleeveLayer(obj/item/I, cloth_slot, layer2use, sleeveindex = 4)
	if(!I?.sleeved)
		return list()
	return ..()

/obj/structure/mannequin/male/sacrificial/warden/breacher
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/breacher
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/breacher
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/tubed

/obj/structure/mannequin/male/sacrificial/warden/skirmisher
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/skirmisher
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/skirmisher
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/tubed/strapped

/obj/structure/mannequin/male/sacrificial/warden/palisade
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/palisade
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/palisade
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/tubed

/obj/structure/mannequin/male/sacrificial/watch/breaker
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/breaker
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/breaker
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial/blue
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/blue
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/old

/obj/structure/mannequin/male/sacrificial/watch/gatekeeper
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/gatekeeper
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/gatekeeper
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial/blue
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/blue
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/old

/obj/structure/mannequin/male/sacrificial/watch/bulwark
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/bulwark
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/bulwark
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial/blue
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/blue
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/old

/obj/structure/mannequin/male/sacrificial/temple
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/temple
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/temple
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial/blue
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial/blue
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/tubed/strapped

/obj/structure/mannequin/male/sacrificial/inquisition
	mapping_armor = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/inquisition
	mapping_head = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/inquisition
	mapping_gloves = /obj/item/clothing/gloves/roguetown/plate/sacrificial
	mapping_shoes = /obj/item/clothing/shoes/roguetown/boots/armor/sacrificial
	mapping_mask = /obj/item/clothing/mask/rogue/gasmask/safety
	mapping_neck = /obj/item/clothing/neck/roguetown/gorget/steel

// ---------- Toiler's clothes: the padding and leather worn under the plate. Same protection as the padded gambeson and heavy leather.

/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/toiler
	name = "toiler's gambeson"
	desc = "A thickly padded work coat, quilted by people who cannot afford plate and would rather not be shot in linen. Porters, sappers and shocktroops all wear the same one."

/obj/item/clothing/wrists/roguetown/bracers/leather/heavy/toiler
	name = "toiler's bracers"
	desc = "Hardened leather bracers, scuffed by rope and timber long before anybody swung a sword at them."

/obj/item/clothing/gloves/roguetown/angle/toiler
	name = "toiler's gloves"
	desc = "Heavy brown leather work gloves. They have held shovels, barrows and hot barrels."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = null
	icon_state = "toiler_gloves"
	item_state = "toiler_gloves"
	color = null

/obj/item/clothing/gloves/roguetown/angle/toiler/black
	name = "black toiler's gloves"
	desc = "Heavy work gloves, blackened with soot and oil until somebody decided it was the color."
	icon_state = "toiler_black_gloves"
	item_state = "toiler_black_gloves"

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/toiler
	name = "toiler's boots"
	desc = "Heavy brown leather boots with thick soles, resoled more often than they have been cleaned."
	icon = 'modular_ww2/icons/sacrificial.dmi'
	mob_overlay_icon = 'modular_ww2/icons/sacrificial_onmob.dmi'
	sleeved = null
	icon_state = "toiler_boots"
	item_state = "toiler_boots"

/obj/item/clothing/shoes/roguetown/boots/leather/reinforced/toiler/black
	name = "black toiler's boots"
	desc = "Heavy black leather boots, greased against the mud of roads and trenches."
	icon_state = "toiler_black_boots"
	item_state = "toiler_black_boots"

// ---------- Recipes. Each costs what its plain counterpart costs.

/datum/crafting_recipe/roguetown/sewing/hgambeson/toiler
	name = "toiler's gambeson"
	result = list(/obj/item/clothing/suit/roguetown/armor/gambeson/heavy/toiler)

/datum/crafting_recipe/roguetown/leather/armor/heavybracers/toiler
	name = "toiler's bracers"
	result = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy/toiler

/datum/crafting_recipe/roguetown/leather/heavygloves/toiler
	name = "toiler's gloves"
	result = /obj/item/clothing/gloves/roguetown/angle/toiler

/datum/crafting_recipe/roguetown/leather/footwear/boots_heavy/toiler
	name = "toiler's boots"
	result = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/toiler

/datum/crafting_recipe/roguetown/leather/heavygloves/toiler/black
	name = "black toiler's gloves"
	result = /obj/item/clothing/gloves/roguetown/angle/toiler/black

/datum/crafting_recipe/roguetown/leather/footwear/boots_heavy/toiler/black
	name = "black toiler's boots"
	result = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced/toiler/black

// ---------- Forged on an anvil, from two steel ingots and cured leather.

/datum/anvil_recipe/armor/steel/sacrificial
	abstract_type = /datum/anvil_recipe/armor/steel/sacrificial
	additional_items = list(/obj/item/ingot/steel, /obj/item/natural/hide/cured)

/datum/anvil_recipe/armor/steel/sacrificial/warden_a_cuirass
	name = "Sacrificial Cuirass, Warden Breacher (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/breacher
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/warden_a_helmet
	name = "Sacrificial Helmet, Warden Breacher (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/breacher
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/warden_b_cuirass
	name = "Sacrificial Cuirass, Warden Skirmisher (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/skirmisher
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/warden_b_helmet
	name = "Sacrificial Helmet, Warden Skirmisher (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/skirmisher
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/warden_c_cuirass
	name = "Sacrificial Cuirass, Warden Palisade (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/warden/palisade
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/warden_c_helmet
	name = "Sacrificial Helmet, Warden Palisade (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/warden/palisade
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/watch_a_cuirass
	name = "Sacrificial Cuirass, City Guard Breaker (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/breaker
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/watch_a_helmet
	name = "Sacrificial Helmet, City Guard Breaker (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/breaker
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/watch_b_cuirass
	name = "Sacrificial Cuirass, City Guard Gatekeeper (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/gatekeeper
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/watch_b_helmet
	name = "Sacrificial Helmet, City Guard Gatekeeper (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/gatekeeper
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/watch_c_cuirass
	name = "Sacrificial Cuirass, City Guard Bulwark (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/watch/bulwark
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/watch_c_helmet
	name = "Sacrificial Helmet, City Guard Bulwark (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/watch/bulwark
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/temple_cuirass
	name = "Sacrificial Cuirass, Temple Martyr (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/temple
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/temple_helmet
	name = "Sacrificial Helmet, Temple Martyr (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/temple
	display_category = ITEM_CAT_ARMOR_HELMETS

/datum/anvil_recipe/armor/steel/sacrificial/inquisition_cuirass
	name = "Sacrificial Cuirass, Inquisition Penitent (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/suit/roguetown/armor/plate/half/sacrificial/inquisition
	display_category = ITEM_CAT_ARMOR_CHESTPIECES

/datum/anvil_recipe/armor/steel/sacrificial/inquisition_helmet
	name = "Sacrificial Helmet, Inquisition Penitent (+1 Steel, +1 Cured Leather)"
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/sacrificial/inquisition
	display_category = ITEM_CAT_ARMOR_HELMETS

// ---------- Goblin plate protects as well as sacrificial armor, but the cuirass breaks sooner. Only goblins can wear it

/obj/item/clothing/suit/roguetown/armor/plate/half/iron/goblin
	armor = ARMOR_SACRIFICIAL
	max_integrity = 340
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR

/obj/item/clothing/head/roguetown/helmet/goblin
	armor = ARMOR_SACRIFICIAL
	max_integrity = ARMOR_INT_SACRIFICIAL_HELMET
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR

#undef ARMOR_SACRIFICIAL
#undef ARMOR_INT_SACRIFICIAL_CHEST
#undef ARMOR_INT_SACRIFICIAL_HELMET
#undef ARMOR_INT_SACRIFICIAL_SIDE
