// The Ordinator Casket, a back unit that unfolds into the Otavan Sarcophagus "EXHUMATION".
// Modelled on the MODsuits of tgstation (https://github.com/tgstation/tgstation), AGPL-3.0. Sprites are its "inquisitory" skin.
// Powers are in powers.dm, the visor display in hud.dm.

#define CASKET_FOLDED 0
#define CASKET_MOVING 1
#define CASKET_SEALED 2
/// Armor pieces repair this share of their integrity every second: worn, and while folded away.
#define CASKET_REPAIR_WORN 0.0002
#define CASKET_REPAIR_FOLDED 0.01
/// Healed every second while sealed. Every body part mends at once: this share of what it can take, so 0.025 is 40 seconds from ruined to whole.
#define CASKET_HEAL_SHARE 0.025
/// Taken off the worst wounds of every body part. A torn heart has 100.
#define CASKET_HEAL_WOUNDS 5
#define CASKET_HEAL_OXYGEN 5
#define CASKET_HEAL_TOXIN 2.5
/// Out of 560.
#define CASKET_HEAL_BLOOD 6

/obj/item/storage/backpack/rogue/ordinator_casket
	name = "Ordinator Casket"
	desc = "ABANDON ALL HOPE, ALL YE WHO ENTER."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "casket"
	item_state = "casket"
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK_L|ITEM_SLOT_BACK_R
	resistance_flags = FIRE_PROOF|ACID_PROOF|INDESTRUCTIBLE
	max_integrity = 2000
	equip_sound = 'sound/foley/equip/equip_armor_plate.ogg'
	component_type = /datum/component/storage/concrete/roguetown/casket
	rummage_if_nodrop = FALSE
	experimental_onback = FALSE
	actions_types = list(/datum/action/item_action/casket_toggle)
	light_color = "#cfeef5"
	/// CASKET_FOLDED, CASKET_MOVING or CASKET_SEALED.
	var/suit_state = CASKET_FOLDED
	/// Whoever has it on their back.
	var/mob/living/carbon/human/wearer
	/// Armor pieces, each mapped to the slot it is worn in, in the order they unfold.
	var/list/parts = list()
	/// Armor pieces mapped to whatever the wearer had on in that slot.
	var/list/displaced = list()
	/// Holds folded pieces and displaced clothes. Kept apart from the contents, which are the backpack's storage.
	var/obj/effect/casket_vault/vault
	/// All powers, in the order the visor lists them.
	var/list/datum/action/casket/powers = list()
	var/datum/action/casket/toggled/ward/ward
	var/datum/action/casket/horn/horn
	/// The suit found something to heal a moment ago. Shown on the visor.
	var/mending = FALSE
	/// Set while pieces are being put away on purpose.
	var/putting_away = FALSE
	/// What is drawn on the wearer while sealed.
	var/list/suit_overlays
	/// Pauses before each beep still to come, in deciseconds. Set once the wearer has died.
	var/list/countdown
	/// The dead wearer. Only their revival stops the countdown, not someone else picking the casket up.
	var/datum/weakref/deceased

/datum/component/storage/concrete/roguetown/casket
	screen_max_rows = 8
	screen_max_columns = 6
	max_w_class = WEIGHT_CLASS_NORMAL
	not_while_equipped = FALSE

/obj/effect/casket_vault
	name = "casket interior"
	invisibility = INVISIBILITY_ABSTRACT
	anchored = TRUE

/datum/action/item_action/casket_toggle
	name = "Unfold / Fold the Casket"
	desc = "Seals you inside the EXHUMATION armor, or lets you out."
	check_flags = AB_CHECK_CONSCIOUS
	button_icon = 'modular_ww2/icons/casket/casket.dmi'
	button_icon_state = "power"

/obj/item/storage/backpack/rogue/ordinator_casket/Initialize(mapload)
	. = ..()
	vault = new(null)
	add_part(/obj/item/clothing/shoes/roguetown/exhumation, SLOT_SHOES)
	add_part(/obj/item/clothing/gloves/roguetown/exhumation, SLOT_GLOVES)
	add_part(/obj/item/clothing/suit/roguetown/armor/exhumation, SLOT_ARMOR)
	add_part(/obj/item/clothing/head/roguetown/helmet/exhumation, SLOT_HEAD)
	powers += new /datum/action/casket/toggled/warp(src)
	ward = new(src)
	powers += ward
	horn = new(src)
	powers += horn
	powers += new /datum/action/casket/toggled/jetpack(src)
	powers += new /datum/action/casket/toggled/damocles(src)
	powers += new /datum/action/casket/toggled/headlamp(src)
	powers += new /datum/action/casket/toggled/thermal_visor(src)
	START_PROCESSING(SSprocessing, src)

/obj/item/storage/backpack/rogue/ordinator_casket/Destroy()
	STOP_PROCESSING(SSprocessing, src)
	collapse()
	QDEL_LIST(powers)
	ward = null
	horn = null
	for(var/obj/item/part as anything in parts)
		UnregisterSignal(part, COMSIG_ITEM_DROPPED)
		qdel(part)
	parts.Cut()
	QDEL_NULL(vault)
	wearer = null
	return ..()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/add_part(part_type, slot)
	var/obj/item/part = new part_type(vault)
	parts[part] = slot
	ADD_TRAIT(part, TRAIT_NODROP, CASKET_TRAIT)
	RegisterSignal(part, COMSIG_ITEM_DROPPED, PROC_REF(on_part_dropped))

/obj/item/storage/backpack/rogue/ordinator_casket/examine(mob/user)
	. = ..()
	. += CASKET_SYON_TEXT
	if(suit_state != CASKET_SEALED)
		. += span_notice("Worn on the back, it unfolds into a suit of armor. Pieces it carries mend themselves, fastest while folded away. Sealed, it mends its wearer too.")

/obj/item/storage/backpack/rogue/ordinator_casket/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	return mutable_appearance('modular_ww2/icons/casket/casket.dmi', "worn_casket", -default_layer)

// ---------- Wearing it

/obj/item/storage/backpack/rogue/ordinator_casket/item_action_slot_check(slot, mob/user)
	return slot == SLOT_BACK_L || slot == SLOT_BACK_R

/obj/item/storage/backpack/rogue/ordinator_casket/ui_action_click(mob/user, actiontype)
	if(user == wearer)
		toggle_suit()

/obj/item/storage/backpack/rogue/ordinator_casket/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(!ishuman(user) || (slot != SLOT_BACK_L && slot != SLOT_BACK_R))
		return
	wearer = user
	RegisterSignal(wearer, COMSIG_MOB_DEATH, PROC_REF(on_wearer_death), override = TRUE)
	RegisterSignal(wearer, COMSIG_MOB_LOGIN, PROC_REF(on_wearer_login), override = TRUE)

/obj/item/storage/backpack/rogue/ordinator_casket/dropped(mob/user, silent = FALSE)
	collapse()
	if(wearer)
		UnregisterSignal(wearer, list(COMSIG_MOB_DEATH, COMSIG_MOB_LOGIN))
		wearer = null
	return ..()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/on_wearer_death(datum/source, gibbed)
	SIGNAL_HANDLER
	if(suit_state == CASKET_SEALED)
		INVOKE_ASYNC(src, PROC_REF(start_countdown))
	else if(suit_state == CASKET_MOVING)
		INVOKE_ASYNC(src, PROC_REF(collapse))

/obj/item/storage/backpack/rogue/ordinator_casket/proc/on_wearer_login(datum/source)
	SIGNAL_HANDLER
	if(suit_state == CASKET_SEALED)
		refresh_hud()

/// A piece was torn off by something that ignores TRAIT_NODROP, such as a lost arm.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/on_part_dropped(datum/source, mob/user)
	SIGNAL_HANDLER
	if(putting_away || suit_state == CASKET_FOLDED)
		return
	addtimer(CALLBACK(src, PROC_REF(collapse)), 0)

// ---------- Unfolding and folding

/obj/item/storage/backpack/rogue/ordinator_casket/proc/toggle_suit()
	if(countdown)
		return
	switch(suit_state)
		if(CASKET_FOLDED)
			INVOKE_ASYNC(src, PROC_REF(deploy))
		if(CASKET_SEALED)
			INVOKE_ASYNC(src, PROC_REF(retract))
		else
			to_chat(wearer, span_warning("[src] is still moving!"))

/obj/item/storage/backpack/rogue/ordinator_casket/proc/deploy()
	if(!wearer || suit_state != CASKET_FOLDED)
		return
	if(wearer.get_taur_tail())
		to_chat(wearer, span_warning("[src] was not built for a body like mine."))
		return
	var/list/obstructions = list()
	for(var/slot in list(SLOT_PANTS, SLOT_WRISTS, SLOT_NECK))
		var/obj/item/worn = wearer.get_item_by_slot(slot)
		if(worn && is_obstruction(worn, slot))
			obstructions += "[worn]"
	if(length(obstructions))
		report_obstruction(obstructions.Join(", "))
		return
	for(var/obj/item/part as anything in parts)
		var/obj/item/worn = wearer.get_item_by_slot(parts[part])
		if(worn && HAS_TRAIT(worn, TRAIT_NODROP))
			to_chat(wearer, span_warning("[src] cannot close over [worn]."))
			return
	suit_state = CASKET_MOVING
	ADD_TRAIT(src, TRAIT_NODROP, CASKET_TRAIT)
	wearer.visible_message(span_danger("[src] unfolds and crawls over [wearer]!"), span_userdanger("The casket opens. Cold plates crawl over my limbs!"))
	for(var/obj/item/part as anything in parts)
		playsound(src, 'modular_ww2/sound/casket/mechmove03.ogg', 40, TRUE)
		sleep(0.8 SECONDS)
		if(suit_state != CASKET_MOVING) // collapsed in the meantime
			return
		if(!put_on(part))
			to_chat(wearer, span_warning("[part] will not fit. The casket withdraws."))
			collapse()
			return
	sleep(1 SECONDS)
	if(suit_state == CASKET_MOVING)
		seal()

/// Leaves no room for trousers of any kind, nor for armor on the wrists or neck. An amulet still fits.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/is_obstruction(obj/item/worn, slot)
	if(slot == SLOT_PANTS)
		return TRUE
	if(slot != SLOT_WRISTS && slot != SLOT_NECK)
		return FALSE
	var/obj/item/clothing/armor_piece = worn
	return istype(armor_piece) && armor_piece.has_armor_value()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/report_obstruction(what)
	to_chat(wearer, "<span style='color:[CASKET_COLOR_ALARM]'><b>OBSTRUCTION DETECTED: [uppertext(what)]. REMOVE IT.</b></span>")
	playsound(src, 'modular_ww2/sound/casket/mech_shield_deflect.ogg', 30, FALSE)

/// Nothing that obstructs the suit can be put on while it is out.
/mob/living/carbon/human/can_equip(obj/item/I, slot, disable_warning = FALSE, bypass_equip_delay_self = FALSE)
	var/obj/item/storage/backpack/rogue/ordinator_casket/casket = istype(backl, /obj/item/storage/backpack/rogue/ordinator_casket) ? backl : backr
	if(istype(casket) && casket.suit_state != CASKET_FOLDED && casket.is_obstruction(I, slot))
		if(!disable_warning)
			casket.report_obstruction("[I]")
		return FALSE
	return ..()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/retract()
	if(suit_state != CASKET_SEALED)
		return
	unseal()
	suit_state = CASKET_MOVING
	wearer.visible_message(span_notice("[src] peels away from [wearer] and folds shut."), span_notice("The casket lets me go."))
	for(var/i in length(parts) to 1 step -1)
		playsound(src, 'modular_ww2/sound/casket/mechmove03.ogg', 40, TRUE)
		sleep(0.5 SECONDS)
		if(suit_state != CASKET_MOVING)
			return
		take_off(parts[i])
	finish_folding()

/// Folds everything away at once, whatever state it is in.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/collapse()
	if(suit_state == CASKET_FOLDED)
		return
	if(suit_state == CASKET_SEALED)
		unseal()
	suit_state = CASKET_MOVING
	for(var/obj/item/part as anything in parts)
		take_off(part)
	finish_folding()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/finish_folding()
	suit_state = CASKET_FOLDED
	REMOVE_TRAIT(src, TRAIT_NODROP, CASKET_TRAIT)

/// Puts a piece on, storing whatever is in its way. Returns TRUE if it is worn afterwards.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/put_on(obj/item/part)
	var/slot = parts[part]
	var/obj/item/worn = wearer.get_item_by_slot(slot)
	if(worn)
		if(!wearer.transferItemToLoc(worn, vault))
			return FALSE
		displaced[part] = worn
	wearer.equip_to_slot(part, slot, TRUE)
	return part.loc == wearer

/// Takes a piece off and gives back what it had replaced.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/take_off(obj/item/part)
	putting_away = TRUE
	if(wearer && part.loc == wearer)
		wearer.transferItemToLoc(part, vault, TRUE)
	else if(part.loc != vault)
		part.forceMove(vault)
	putting_away = FALSE
	var/obj/item/worn = displaced[part]
	displaced -= part
	if(QDELETED(worn))
		return
	if(!QDELETED(wearer) && !wearer.get_item_by_slot(parts[part]))
		wearer.equip_to_slot(worn, parts[part], TRUE)
	if(worn.loc == vault)
		worn.forceMove(drop_location() || get_turf(wearer))

/obj/item/storage/backpack/rogue/ordinator_casket/proc/seal()
	suit_state = CASKET_SEALED
	icon_state = "casket_sealed"
	for(var/trait in list(TRAIT_NOFALLDAMAGE2, TRAIT_NOFIRE, TRAIT_RESISTHEAT, TRAIT_RESISTCOLD))
		ADD_TRAIT(wearer, trait, CASKET_TRAIT)
	wearer.apply_status_effect(/datum/status_effect/buff/exhumation)
	wearer.hide_body_under_casket(src)
	update_suit_overlay()
	for(var/datum/action/casket/power as anything in powers)
		power.Grant(wearer)
	refresh_hud()
	playsound(src, 'modular_ww2/sound/casket/mechmove03.ogg', 60, TRUE)
	wearer.playsound_local(get_turf(src), 'modular_ww2/sound/casket/nominal.ogg', 50)
	wearer.visible_message(span_danger("[wearer] is sealed inside the EXHUMATION!"))
	to_chat(wearer, "<span style='color:[CASKET_COLOR]'><b>OTAVAN SARCOPHAGUS \"EXHUMATION\" SEALED. THE SHARD BURNS WITHOUT END.</b></span>")

/obj/item/storage/backpack/rogue/ordinator_casket/proc/unseal()
	for(var/datum/action/casket/power as anything in powers)
		power.shut_down() // while the fall protection is still there
		power.Remove(wearer)
	icon_state = "casket"
	wearer.remove_status_effect(/datum/status_effect/buff/exhumation)
	clear_hud()
	if(suit_overlays)
		wearer.cut_overlay(suit_overlays)
		suit_overlays = null
	wearer.show_body_from_casket()
	for(var/trait in list(TRAIT_NOFALLDAMAGE2, TRAIT_NOFIRE, TRAIT_RESISTHEAT, TRAIT_RESISTCOLD))
		REMOVE_TRAIT(wearer, trait, CASKET_TRAIT)

// ---------- Dying in it. The shard goes off about ten seconds later, unless the wearer is brought back first.

/obj/item/storage/backpack/rogue/ordinator_casket/proc/start_countdown()
	if(countdown)
		return
	deceased = WEAKREF(wearer)
	countdown = list(10, 10, 10, 9, 8, 7, 6, 5, 4, 4, 3, 3, 2, 2, 2, 2)
	for(var/datum/action/casket/power as anything in powers)
		power.shut_down()
	var/turf/here = get_turf(src)
	here?.visible_message(span_userdanger("The EXHUMATION goes still. Then something inside it begins to beep..."))
	log_game("EXHUMATION suit countdown started on [key_name(wearer)] at [loc_name(src)]")
	message_admins("The EXHUMATION suit on [key_name_admin(wearer)] is about to detonate at [ADMIN_VERBOSEJMP(src)].")
	addtimer(CALLBACK(src, PROC_REF(beep)), 1 SECONDS)

/obj/item/storage/backpack/rogue/ordinator_casket/proc/beep()
	var/mob/living/dead_wearer = deceased?.resolve()
	if(dead_wearer && dead_wearer.stat != DEAD)
		countdown = null
		deceased = null
		set_light(l_on = FALSE)
		dead_wearer.visible_message(span_notice("The beeping stops. The EXHUMATION stirs."))
		return
	if(!length(countdown))
		playsound(src, 'modular_ww2/sound/casket/countdown_final.ogg', 100, FALSE, 7)
		addtimer(CALLBACK(src, PROC_REF(detonate)), 0.7 SECONDS)
		return
	playsound(src, 'modular_ww2/sound/casket/countdown_beep.ogg', 90, FALSE, 7)
	set_light(4, 2, 1, l_color = (length(countdown) % 2) ? "#ff2a20" : "#7a0f0c", l_on = TRUE)
	addtimer(CALLBACK(src, PROC_REF(beep)), popleft(countdown))

/// As large as the server's explosion limits allow. Destroys the casket, but spills what was stored in it first.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/detonate()
	var/turf/epicenter = get_turf(src)
	collapse()
	if(!epicenter)
		qdel(src)
		return
	emptyStorage()
	epicenter.visible_message(span_userdanger("The shard of COMET SYON breaks!"))
	explosion(epicenter, 3, 7, 14, flame_range = 7, soundin = pick('modular_ww2/sound/explosives/arty1.ogg', 'modular_ww2/sound/explosives/arty3.ogg', 'modular_ww2/sound/explosives/arty5.ogg'), cause = src)
	qdel(src)

/// Everything the suit does for its wearer's body.
/datum/status_effect/buff/exhumation
	id = "exhumation"
	alert_type = /atom/movable/screen/alert/status_effect/buff/exhumation
	needs_processing = FALSE
	effectedstats = list(STATKEY_STR = 5, STATKEY_PER = 5, STATKEY_INT = 5, STATKEY_CON = 5, STATKEY_WIL = 5, STATKEY_SPD = 5, STATKEY_LCK = 5)

/atom/movable/screen/alert/status_effect/buff/exhumation
	name = "EXHUMATION"
	desc = "The shard burns, and I burn with it. My flesh knits itself shut."
	icon_state = "buff"

// ---------- Looks. The sealed suit replaces the whole body, so it fits every race and sex alike.

/mob/living/carbon/human
	/// The casket this human is sealed inside.
	var/obj/item/storage/backpack/rogue/ordinator_casket/sealed_casket

/// Layers that still show while sealed: held items, cuffs, fire and lights.
/mob/living/carbon/human/proc/shows_over_casket(cache_index)
	var/static/list/visible_layers = list(HANDS_LAYER, HANDS_BEHIND_LAYER, HANDCUFF_LAYER, LEGCUFF_LAYER, FIRE_LAYER, HALO_LAYER, SUNDER_LAYER)
	return cache_index in visible_layers

/mob/living/carbon/human/apply_overlay(cache_index, update_vision = TRUE)
	if(sealed_casket && !shows_over_casket(cache_index))
		if(update_vision)
			request_overlay_vision_update()
		return overlays_standing[cache_index] // remembered, and drawn when the suit opens
	return ..()

/mob/living/carbon/human/proc/hide_body_under_casket(obj/item/storage/backpack/rogue/ordinator_casket/casket)
	sealed_casket = casket
	for(var/i in 1 to TOTAL_LAYERS)
		if(overlays_standing[i] && !shows_over_casket(i))
			cut_overlay(overlays_standing[i])

/mob/living/carbon/human/proc/show_body_from_casket()
	if(!sealed_casket)
		return
	sealed_casket = null
	for(var/i in 1 to TOTAL_LAYERS)
		if(overlays_standing[i] && !shows_over_casket(i))
			add_overlay(overlays_standing[i])

/obj/item/storage/backpack/rogue/ordinator_casket/proc/update_suit_overlay()
	if(suit_state != CASKET_SEALED)
		return
	if(suit_overlays)
		wearer.cut_overlay(suit_overlays)
	suit_overlays = list(mutable_appearance('modular_ww2/icons/casket/casket.dmi', "suit", -ARMOR_LAYER))
	for(var/datum/action/casket/toggled/power in powers)
		if(power.active && power.suit_overlay)
			suit_overlays += mutable_appearance('modular_ww2/icons/casket/casket.dmi', power.suit_overlay, -power.suit_overlay_layer)
	wearer.add_overlay(suit_overlays)

// ---------- Upkeep, once a second

/obj/item/storage/backpack/rogue/ordinator_casket/process()
	for(var/obj/item/part as anything in parts)
		if(part.obj_integrity < part.max_integrity)
			part.obj_integrity = min(part.max_integrity, part.obj_integrity + part.max_integrity * (part.loc == vault ? CASKET_REPAIR_FOLDED : CASKET_REPAIR_WORN))
		if(part.obj_broken && part.loc == vault && part.obj_integrity >= part.max_integrity * 0.5)
			part.obj_fix(null, FALSE)
	if(suit_state != CASKET_SEALED || QDELETED(wearer))
		return
	if(wearer.nutrition < NUTRITION_LEVEL_WELL_FED)
		wearer.adjust_nutrition(5)
	if(wearer.hydration < HYDRATION_LEVEL_HYDRATED)
		wearer.adjust_hydration(5)
	if(wearer.has_status_effect(/datum/status_effect/debuff/sleepytime) || wearer.has_status_effect(/datum/status_effect/debuff/sleepytime/t2) || wearer.has_status_effect(/datum/status_effect/debuff/sleepytime/t3))
		to_chat(wearer, "<span style='color:[CASKET_COLOR]'><b>ADMINISTERING WAKE</b></span>")
		wearer.remove_sleep_depravation(TRUE)
	regenerate()
	for(var/datum/action/casket/power as anything in powers)
		power.tick()
	update_hud()

/// Mends the wearer: damage, open wounds and broken bones, lost blood. Does not bring back the dead or regrow limbs.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/regenerate()
	mending = FALSE
	if(wearer.stat == DEAD)
		return
	var/redraw = FALSE
	for(var/obj/item/bodypart/limb as anything in wearer.bodyparts)
		if(length(limb.wounds))
			mending = TRUE
			limb.heal_wounds(CASKET_HEAL_WOUNDS)
		if(limb.brute_dam || limb.burn_dam)
			mending = TRUE
			var/amount = limb.max_damage * CASKET_HEAL_SHARE
			if(limb.heal_damage(amount, amount, 0, null, FALSE))
				redraw = TRUE
	if(mending)
		wearer.updatehealth()
	if(redraw)
		wearer.update_damage_overlays()
	if(wearer.getOxyLoss())
		mending = TRUE
		wearer.adjustOxyLoss(-CASKET_HEAL_OXYGEN)
	if(wearer.getToxLoss())
		mending = TRUE
		wearer.adjustToxLoss(-CASKET_HEAL_TOXIN, forced = TRUE)
	if(wearer.blood_volume < BLOOD_VOLUME_NORMAL)
		mending = TRUE
		wearer.set_blood_volume(min(BLOOD_VOLUME_NORMAL, wearer.blood_volume + CASKET_HEAL_BLOOD))

/// Integrity of the whole suit, from 0 to 100.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/get_armor_percent()
	var/current = 0
	var/total = 0
	for(var/obj/item/part as anything in parts)
		current += part.obj_integrity
		total += part.max_integrity
	return total ? round(100 * current / total) : 0

// ---------- The armor

/// Better than blacksteel at everything. Slash, stab and piercing block one tier more than any weapon can penetrate.
#define ARMOR_EXHUMATION list("blunt" = DR_ULTRA, "slash" = 5, "stab" = 5, "piercing" = 5, "fire" = DR_ULTRA, "acid" = DR_ULTRA, "bullet" = DR_ULTRA)
#define EXHUMATION_RATING 95
/// Each piece has this many times the original integrity of its blacksteel counterpart: 1800 for the plate, 1500 helm, 1200 gauntlets and boots.
#define EXHUMATION_INTEGRITY_MULT 3

/obj/item/clothing/head/roguetown/helmet/exhumation
	name = "EXHUMATION helm"
	desc = "The helm of the Otavan Sarcophagus \"EXHUMATION\". ABANDON ALL HOPE, ALL YE WHO ENTER."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "helm"
	item_state = "helm"
	slot_flags = ITEM_SLOT_HEAD
	body_parts_covered = FULL_HEAD|NECK
	flags_inv = HIDEEARS|HIDEFACE|HIDEHAIR|HIDEFACIALHAIR|HIDESNOUT
	flags_cover = HEADCOVERSEYES|HEADCOVERSMOUTH
	clothing_flags = BLOCK_GAS_SMOKE_EFFECT
	armor = ARMOR_EXHUMATION
	ballistic_rating = EXHUMATION_RATING
	max_integrity = ARMOR_INT_HELMET_BLACKSTEEL * EXHUMATION_INTEGRITY_MULT / ARMOR_INT_MULT
	resistance_flags = FIRE_PROOF|ACID_PROOF
	allowed_race = null
	smeltresult = null
	anvilrepair = null
	experimental_inhand = FALSE
	experimental_onhip = FALSE

/obj/item/clothing/suit/roguetown/armor/exhumation
	name = "Otavan Sarcophagus \"EXHUMATION\""
	desc = "ABANDON ALL HOPE, ALL YE WHO ENTER."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "plate"
	item_state = "plate"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	armor = ARMOR_EXHUMATION
	ballistic_rating = EXHUMATION_RATING
	armor_class = ARMOR_CLASS_NONE // it carries itself, so no training is needed
	blocking_behavior = null
	max_integrity = ARMOR_INT_CHEST_PLATE_BLACKSTEEL * EXHUMATION_INTEGRITY_MULT / ARMOR_INT_MULT
	resistance_flags = FIRE_PROOF|ACID_PROOF
	allowed_race = null
	sleeved = null
	sleevetype = null
	boobed = FALSE
	smeltresult = null
	anvilrepair = null
	attachment_component = null
	experimental_onhip = FALSE

/obj/item/clothing/gloves/roguetown/exhumation
	name = "EXHUMATION gauntlets"
	desc = "The gauntlets of the Otavan Sarcophagus \"EXHUMATION\". ABANDON ALL HOPE, ALL YE WHO ENTER."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "gauntlets"
	item_state = "gauntlets"
	armor = ARMOR_EXHUMATION
	ballistic_rating = EXHUMATION_RATING
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL * EXHUMATION_INTEGRITY_MULT / ARMOR_INT_MULT
	resistance_flags = FIRE_PROOF|ACID_PROOF
	blocksound = PLATEHIT
	allowed_race = null
	sleeved = null
	sleevetype = null
	sewrepair = FALSE
	unarmed_bonus = 5
	attachment_component = null

/obj/item/clothing/shoes/roguetown/exhumation
	name = "EXHUMATION sabatons"
	desc = "The sabatons of the Otavan Sarcophagus \"EXHUMATION\". ABANDON ALL HOPE, ALL YE WHO ENTER."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "sabatons"
	item_state = "sabatons"
	armor = ARMOR_EXHUMATION
	ballistic_rating = EXHUMATION_RATING
	max_integrity = ARMOR_INT_SIDE_BLACKSTEEL * EXHUMATION_INTEGRITY_MULT / ARMOR_INT_MULT
	resistance_flags = FIRE_PROOF|ACID_PROOF
	blocksound = PLATEHIT
	allowed_race = null
	sewrepair = FALSE

/obj/item/clothing/head/roguetown/helmet/exhumation/examine(mob/user)
	. = ..()
	. += CASKET_SYON_TEXT

/obj/item/clothing/suit/roguetown/armor/exhumation/examine(mob/user)
	. = ..()
	. += CASKET_SYON_TEXT

/obj/item/clothing/gloves/roguetown/exhumation/examine(mob/user)
	. = ..()
	. += CASKET_SYON_TEXT

/obj/item/clothing/shoes/roguetown/exhumation/examine(mob/user)
	. = ..()
	. += CASKET_SYON_TEXT

/obj/item/clothing/head/roguetown/helmet/exhumation/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	return mutable_appearance('modular_ww2/icons/casket/casket.dmi', "worn_helm", -default_layer)

/obj/item/clothing/suit/roguetown/armor/exhumation/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	return mutable_appearance('modular_ww2/icons/casket/casket.dmi', "worn_plate", -default_layer)

/obj/item/clothing/gloves/roguetown/exhumation/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	return mutable_appearance('modular_ww2/icons/casket/casket.dmi', "worn_gauntlets", -default_layer)

/obj/item/clothing/shoes/roguetown/exhumation/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	return mutable_appearance('modular_ww2/icons/casket/casket.dmi', "worn_sabatons", -default_layer)

/// Clouds cannot get into a sealed suit.
/obj/effect/particle_effect/smoke/smoke_mob(mob/living/carbon/C)
	if(ishuman(C))
		var/mob/living/carbon/human/victim = C
		if(victim.sealed_casket)
			return 0
	return ..()

#undef CASKET_FOLDED
#undef CASKET_MOVING
#undef CASKET_REPAIR_WORN
#undef CASKET_REPAIR_FOLDED
#undef CASKET_HEAL_SHARE
#undef CASKET_HEAL_WOUNDS
#undef CASKET_HEAL_OXYGEN
#undef CASKET_HEAL_TOXIN
#undef CASKET_HEAL_BLOOD
#undef ARMOR_EXHUMATION
#undef EXHUMATION_RATING
#undef EXHUMATION_INTEGRITY_MULT
