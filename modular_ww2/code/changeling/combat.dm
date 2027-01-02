// ---------- Fleshmend

/datum/action/changeling/fleshmend
	name = "Fleshmend"
	desc = "Our flesh rapidly regenerates, healing our burns, bruises, and shortness of breath. Costs 20 chemicals."
	helptext = "If we are on fire, the healing effect will not function. Does not regrow limbs or restore lost blood. Functions while unconscious."
	button_icon_state = "fleshmend"
	category = "combat"
	chemical_cost = 20
	dna_cost = 2
	req_stat = UNCONSCIOUS

/datum/action/changeling/fleshmend/sting_action(mob/living/user, mob/living/victim)
	if(user.has_status_effect(/datum/status_effect/changeling_fleshmend))
		user.balloon_alert(user, "already fleshmending!")
		return FALSE
	to_chat(user, span_notice("We begin to heal rapidly."))
	user.apply_status_effect(/datum/status_effect/changeling_fleshmend)
	return TRUE

/datum/status_effect/changeling_fleshmend
	id = "changeling_fleshmend"
	duration = 10 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/fleshmend

/datum/status_effect/changeling_fleshmend/tick()
	if(linked_alert)
		linked_alert.icon_state = owner.on_fire ? "fleshmend_fire" : "fleshmend"
	if(owner.on_fire)
		return
	owner.adjustBruteLoss(-4, FALSE)
	owner.adjustFireLoss(-2, FALSE)
	owner.adjustOxyLoss(-4)

// ---------- Gene Stim

/datum/action/changeling/adrenaline
	name = "Gene Stim"
	desc = "We concentrate our chemicals into a potent stimulant, rendering our form stupendously robust against being incapacitated. Costs 25 chemicals."
	helptext = "Disregards any condition that has stunned us. For 20 seconds our form recovers massive stamina and shrugs off stuns and pain."
	button_icon_state = "adrenaline"
	category = "combat"
	chemical_cost = 25
	dna_cost = 2

/datum/action/changeling/adrenaline/sting_action(mob/living/user, mob/living/victim)
	user.remove_CC()
	user.set_resting(FALSE)
	user.apply_status_effect(/datum/status_effect/changeling_adrenaline)
	to_chat(user, span_changeling("The staggering rush of a stimulant honed precisely to our biology is INVIGORATING. We will not be subdued."))
	return TRUE

/datum/status_effect/changeling_adrenaline
	id = "changeling_adrenaline"
	duration = 20 SECONDS
	alert_type = null
	var/static/list/given_traits = list(TRAIT_NOPAIN, TRAIT_IGNOREDAMAGESLOWDOWN, TRAIT_SLEEPIMMUNE)

/datum/status_effect/changeling_adrenaline/on_apply()
	. = ..()
	for(var/trait in given_traits)
		ADD_TRAIT(owner, trait, CHANGELING_TRAIT)
	owner.update_movespeed()
	tick()
	return TRUE

/datum/status_effect/changeling_adrenaline/tick()
	owner.AdjustStun(-10, FALSE)
	owner.AdjustKnockdown(-10, FALSE)
	owner.AdjustImmobilized(-10, FALSE)
	owner.AdjustParalyzed(-10, FALSE)
	owner.AdjustUnconscious(-10)
	owner.stamina_add(-15)
	owner.Jitter(5)

/datum/status_effect/changeling_adrenaline/on_remove()
	. = ..()
	for(var/trait in given_traits)
		REMOVE_TRAIT(owner, trait, CHANGELING_TRAIT)
	owner.update_movespeed()

// ---------- Weapons grown from an arm

/datum/action/changeling/weapon
	category = "combat"
	req_stat = CONSCIOUS
	var/weapon_type
	var/weapon_name = "weapon"

/datum/action/changeling/weapon/Remove(mob/remove_from)
	retract(remove_from)
	return ..()

/// Turns the weapon back into an arm. Returns TRUE if there was one.
/datum/action/changeling/weapon/proc/retract(mob/living/user)
	for(var/obj/item/held as anything in user?.held_items)
		if(!istype(held, weapon_type) || istype(held, /obj/item/rogueweapon/changeling_armblade/false))
			continue
		qdel(held)
		playsound(user, 'modular_ww2/sound/changeling/blobattack.ogg', 30, TRUE)
		user.visible_message(span_warning("With a sickening crunch, [user] reforms [user.p_their()] [weapon_name] into an arm!"), span_notice("We assimilate the [weapon_name] back into our body."), span_hear("I hear organic matter ripping and tearing!"))
		user.update_inv_hands()
		return TRUE

/datum/action/changeling/weapon/try_to_sting(mob/living/user, mob/living/victim)
	if(retract(user))
		return
	return ..()

/datum/action/changeling/weapon/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/human/body = user
	var/arm = (body.active_hand_index % 2) ? BODY_ZONE_L_ARM : BODY_ZONE_R_ARM
	if(body.regenerate_limb(arm))
		body.visible_message(span_warning("[body]'s missing arm reforms, making a loud, grotesque sound!"), span_userdanger("Our arm regrows, making a loud, crunchy sound and giving us great pain!"), span_hear("I hear organic matter ripping and tearing!"))
		body.emote("scream")
	var/obj/item/held = body.get_active_held_item()
	if(held && !body.dropItemToGround(held))
		body.balloon_alert(body, "hand occupied!")
		return FALSE
	var/obj/item/weapon = new weapon_type(body)
	prepare(weapon, body)
	if(!body.put_in_active_hand(weapon))
		if(!QDELETED(weapon))
			qdel(weapon)
		body.balloon_alert(body, "hand unusable!")
		return FALSE
	playsound(body, 'modular_ww2/sound/changeling/blobattack.ogg', 30, TRUE)
	return TRUE

/datum/action/changeling/weapon/proc/prepare(obj/item/weapon, mob/living/carbon/human/body)
	changeling_fit_inhand(weapon, body)

/// Uses the held sprite that matches the body: arms sit closer in on women.
/proc/changeling_fit_inhand(obj/item/weapon, mob/living/body)
	if(body.gender == FEMALE)
		weapon.lefthand_file = 'modular_ww2/icons/changeling/inhand_left_f.dmi'
		weapon.righthand_file = 'modular_ww2/icons/changeling/inhand_right_f.dmi'
	else
		weapon.lefthand_file = 'modular_ww2/icons/changeling/inhand_left.dmi'
		weapon.righthand_file = 'modular_ww2/icons/changeling/inhand_right.dmi'
	weapon.inhand_x_dimension = 32
	weapon.inhand_y_dimension = 32
	ADD_TRAIT(weapon, TRAIT_NODROP, CHANGELING_TRAIT)

// ---------- Arm Blade

/datum/action/changeling/weapon/arm_blade
	name = "Arm Blade"
	desc = "We reform one of our arms into a deadly blade. Costs 20 chemicals."
	helptext = "We may retract our armblade in the same manner as we form it. It smashes tables and pries locked doors open. Cannot be used while in lesser form."
	button_icon_state = "arm_blade"
	chemical_cost = 20
	dna_cost = 2
	weapon_type = /obj/item/rogueweapon/changeling_armblade
	weapon_name = "blade"

/datum/action/changeling/weapon/arm_blade/prepare(obj/item/weapon, mob/living/carbon/human/body)
	..()
	body.visible_message(span_warning("A grotesque blade forms around [body]'s arm!"), span_warning("Our arm twists and mutates, transforming it into a deadly blade."), span_hear("I hear organic matter ripping and tearing!"))

/datum/intent/sword/cut/changeling
	name = "cut"
	penfactor = PEN_HEAVY
	damfactor = 1

/datum/intent/sword/chop/changeling
	name = "chop"
	penfactor = PEN_HEAVY
	damfactor = 1

/datum/intent/sword/thrust/changeling
	name = "impale"
	penfactor = PEN_HEAVY
	damfactor = 1

/obj/item/rogueweapon/changeling_armblade
	name = "arm blade"
	desc = "A grotesque blade made out of bone and flesh that cleaves through people as a hot knife through butter."
	icon = CHANGELING_ITEM_ICON
	icon_state = "arm_blade"
	item_state = "arm_blade"
	experimental_inhand = FALSE
	experimental_onhip = FALSE
	experimental_onback = FALSE
	item_flags = DROPDEL
	slot_flags = NONE
	icon_angle = 180 // the sprite points left
	w_class = WEIGHT_CLASS_HUGE
	force = 35
	throwforce = 0
	possible_item_intents = list(/datum/intent/sword/cut/changeling, /datum/intent/sword/chop/changeling, /datum/intent/sword/thrust/changeling)
	associated_skill = /datum/skill/combat/unarmed // it is our arm
	sharpness = IS_SHARP
	can_parry = TRUE
	wdefense = 5
	wlength = WLENGTH_NORMAL
	minstr = 0
	max_blade_int = 1000
	max_integrity = 1000
	resistance_flags = FIRE_PROOF|ACID_PROOF
	sellprice = 0
	smeltresult = null
	anvilrepair = null
	has_item_quality = FALSE
	var/prying = FALSE

/// Bone does not go dull.
/obj/item/rogueweapon/changeling_armblade/remove_bintegrity(amt as num, mob/user)
	return TRUE

/obj/item/rogueweapon/changeling_armblade/proc/fit_to(mob/living/body)
	changeling_fit_inhand(src, body)

/obj/item/rogueweapon/changeling_armblade/afterattack(atom/target, mob/user, proximity_flag, click_parameters)
	. = ..()
	if(!proximity_flag || QDELETED(target) || prying)
		return
	if(istype(target, /obj/structure/table))
		var/obj/structure/table/table = target
		table.deconstruct(FALSE)
		return
	var/obj/structure/mineral_door/door = target
	if(!istype(door) || door.door_opened || !door.density)
		return
	prying = TRUE
	user.visible_message(span_warning("[user] jams [src] into [door] and starts prying it open!"), span_warning("We start forcing [door] open."), span_hear("I hear wood and metal groaning."))
	door.door_rattle()
	if(do_after(user, 10 SECONDS, target = door) && !door.door_opened)
		user.visible_message(span_warning("[user] forces [door] open with [user.p_their()] [name]!"), span_warning("We force [door] open."))
		door.locked = FALSE
		door.Open()
	prying = FALSE

/obj/item/rogueweapon/changeling_armblade/false
	desc = "A grotesque mass of flesh that used to be your arm. Although it looks dangerous at first, you can tell it's actually quite dull and useless."
	force = 5
	sharpness = IS_BLUNT
	possible_item_intents = list(/datum/intent/simple/headbutt)
	prying = TRUE // it can't

/obj/item/rogueweapon/changeling_armblade/false/proc/wither()
	var/mob/living/victim = loc
	if(istype(victim))
		playsound(victim, 'modular_ww2/sound/changeling/blobattack.ogg', 30, TRUE)
		victim.visible_message(span_warning("With a sickening crunch, [victim] reforms [victim.p_their()] [name] into an arm!"), span_warning("[src] reforms back to normal."), span_hear("I hear organic matter ripping and tearing!"))
	qdel(src)
	if(istype(victim))
		victim.update_inv_hands()

// ---------- Tentacle

/datum/action/changeling/weapon/tentacle
	name = "Tentacle"
	desc = "We ready a tentacle to grab items or victims with. Costs 10 chemicals."
	helptext = "We can use it once, up to 8 paces away, on a distant item or person. What it does to people depends on our intent: reel drags them closer, disarm takes what they are holding, and impale pulls them into our hold and strikes them with any sharp weapon or arm blade in our other hand. Cannot be used while in lesser form."
	button_icon_state = "tentacle"
	chemical_cost = 10
	dna_cost = 2
	weapon_type = /obj/item/changeling_tentacle
	weapon_name = "tentacle"

/datum/action/changeling/weapon/tentacle/prepare(obj/item/weapon, mob/living/carbon/human/body)
	..()
	to_chat(body, span_notice("We prepare to extend a tentacle."))

/datum/intent/changeling_tentacle
	name = "reel"
	desc = "Drag them closer."
	icon_state = "ingrab"
	noaa = TRUE
	reach = 1

/datum/intent/changeling_tentacle/disarm
	name = "disarm"
	desc = "Take what they are holding."
	icon_state = "intake"

/datum/intent/changeling_tentacle/impale
	name = "impale"
	desc = "Pull them into our hold, and strike them with whatever sharp thing our other hand holds."
	icon_state = "instab"

/obj/item/changeling_tentacle
	name = "tentacle"
	desc = "A fleshy tentacle that can stretch out and grab things or people."
	icon = CHANGELING_ITEM_ICON
	icon_state = "tentacle"
	item_state = "tentacle"
	experimental_inhand = FALSE
	item_flags = DROPDEL|NOBLUDGEON
	slot_flags = NONE
	icon_angle = 180
	w_class = WEIGHT_CLASS_HUGE
	force = 0
	throwforce = 0
	possible_item_intents = list(/datum/intent/changeling_tentacle, /datum/intent/changeling_tentacle/disarm, /datum/intent/changeling_tentacle/impale)
	var/mob/living/holder

/obj/item/changeling_tentacle/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(!isliving(user) || holder)
		return
	holder = user
	RegisterSignal(holder, COMSIG_MOB_CLICKON, PROC_REF(on_click))

/obj/item/changeling_tentacle/dropped(mob/user, silent = FALSE)
	let_go()
	return ..()

/obj/item/changeling_tentacle/Destroy()
	let_go()
	return ..()

/obj/item/changeling_tentacle/proc/let_go()
	if(holder)
		UnregisterSignal(holder, COMSIG_MOB_CLICKON)
		holder = null

/obj/item/changeling_tentacle/proc/on_click(mob/living/source, atom/clicked, params)
	SIGNAL_HANDLER
	var/list/modifiers = params2list(params)
	if(!modifiers["left"] || modifiers["shift"] || modifiers["ctrl"] || modifiers["alt"])
		return
	if(source.get_active_held_item() != src || source.incapacitated() || !isturf(source.loc) || clicked == src)
		return
	if(!isturf(clicked) && !isturf(clicked.loc))
		return
	INVOKE_ASYNC(src, PROC_REF(launch), source, clicked, params)
	return COMSIG_MOB_CANCEL_CLICKON

/obj/item/changeling_tentacle/proc/launch(mob/living/user, atom/clicked, params)
	var/turf/start = get_turf(user)
	if(get_turf(clicked) == start)
		return
	var/obj/projectile/changeling_tentacle/shot = new(start)
	shot.firer = user
	shot.mode = user.used_intent?.type
	shot.def_zone = user.zone_selected
	shot.preparePixelProjectile(clicked, user, params)
	user.face_atom(clicked)
	playsound(user, 'modular_ww2/sound/changeling/splat.ogg', 50, TRUE)
	user.changeNext_move(CLICK_CD_MELEE)
	shot.fire()
	qdel(src)

/obj/projectile/changeling_tentacle
	name = "tentacle"
	icon = CHANGELING_ITEM_ICON
	icon_state = "tentacle_end"
	pass_flags = PASSTABLE
	damage = 0
	nodamage = TRUE
	damage_type = BRUTE
	range = 8
	ricochets_max = 0
	hitsound = 'modular_ww2/sound/changeling/splat.ogg'
	/// The intent it was launched with.
	var/mode
	var/datum/beam/chain

/obj/projectile/changeling_tentacle/fire(angle, atom/direct_target)
	if(firer)
		chain = firer.Beam(src, icon_state = "tentacle", icon = 'modular_ww2/icons/changeling/beam.dmi', emissive = FALSE)
	return ..()

/obj/projectile/changeling_tentacle/Destroy()
	QDEL_NULL(chain)
	return ..()

/obj/projectile/changeling_tentacle/on_hit(atom/target, blocked = FALSE)
	var/mob/living/puller = firer
	if(!isliving(puller) || blocked >= 100)
		return BULLET_ACT_BLOCK
	if(isitem(target))
		reel_item(target, puller)
		return BULLET_ACT_HIT
	. = ..()
	var/mob/living/victim = target
	if(!isliving(victim) || victim.anchored || victim.throwing)
		return
	if(mode == /datum/intent/changeling_tentacle/disarm)
		var/obj/item/stolen = victim.get_active_held_item()
		if(!stolen)
			to_chat(puller, span_danger("[victim] has nothing in hand to disarm!"))
			return
		if(!victim.dropItemToGround(stolen))
			to_chat(puller, span_warning("We can't seem to pry [stolen] off [victim]'s hands!"))
			return
		victim.visible_message(span_danger("[stolen] is yanked off [victim]'s hand by [src]!"), span_userdanger("A tentacle pulls [stolen] away from me!"))
		reel_item(stolen, puller)
		return
	var/datum/callback/on_landing
	if(mode == /datum/intent/changeling_tentacle/impale)
		on_landing = CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(changeling_tentacle_grab), puller, victim)
	victim.visible_message(span_danger("[victim] is grabbed by [puller]'s [name]!"), span_userdanger("A tentacle grabs me and pulls me towards [puller]!"))
	log_combat(puller, victim, "pulled", "tentacle")
	victim.throw_at(get_step_towards(puller, victim), 8, 2, puller, diagonals_first = TRUE, callback = on_landing)

/obj/projectile/changeling_tentacle/proc/reel_item(obj/item/caught, mob/living/puller)
	if(caught.anchored || !isturf(caught.loc))
		return
	to_chat(puller, span_notice("We pull [caught] towards ourselves."))
	caught.throw_at(puller, 10, 2, null, diagonals_first = TRUE, callback = CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(changeling_tentacle_catch), puller, caught))

/proc/changeling_tentacle_catch(mob/living/puller, obj/item/caught)
	if(!QDELETED(puller) && !QDELETED(caught) && isturf(caught.loc) && get_dist(puller, caught) <= 1 && !puller.get_active_held_item())
		puller.put_in_active_hand(caught)

/proc/changeling_tentacle_grab(mob/living/carbon/puller, mob/living/victim)
	if(QDELETED(puller) || QDELETED(victim) || !puller.Adjacent(victim) || puller.incapacitated())
		return
	if(!puller.get_active_held_item())
		victim.grabbedby(puller)
		victim.grippedby(puller, instant = TRUE)
	var/obj/item/weapon = puller.get_inactive_held_item()
	if(!weapon || !weapon.sharpness)
		return
	puller.swap_hand()
	if(puller.get_active_held_item() == weapon)
		victim.visible_message(span_danger("[puller] impales [victim]!"), span_userdanger("[puller] pulls me onto [puller.p_their()] [weapon.name]!"))
		weapon.melee_attack_chain(puller, victim)

// ---------- Organic Shield

/datum/action/changeling/weapon/shield
	name = "Organic Shield"
	desc = "We reform one of our arms into a hard shield. Costs 20 chemicals."
	helptext = "Organic tissue cannot resist damage forever; the shield will break after it is hit too much. It takes three hits for every genome we have gathered. Cannot be used while in lesser form."
	button_icon_state = "organic_shield"
	chemical_cost = 20
	dna_cost = 1
	weapon_type = /obj/item/rogueweapon/shield/changeling
	weapon_name = "shield"

/datum/action/changeling/weapon/shield/prepare(obj/item/weapon, mob/living/carbon/human/body)
	..()
	var/obj/item/rogueweapon/shield/changeling/shield = weapon
	var/datum/antagonist/changeling/changeling = get_changeling()
	shield.remaining_uses = round(changeling.absorbed_count * 3)
	body.visible_message(span_warning("The end of [body]'s hand inflates rapidly, forming a huge shield-like mass!"), span_warning("We inflate our hand into a strong shield."), span_hear("I hear organic matter ripping and tearing!"))

/obj/item/rogueweapon/shield/changeling
	name = "shield-like mass"
	desc = "A mass of tough, boney tissue. You can still see the fingers as a twisted pattern in the shield."
	icon = CHANGELING_ITEM_ICON
	icon_state = "ling_shield"
	item_state = "ling_shield"
	experimental_inhand = FALSE
	experimental_onhip = FALSE
	experimental_onback = FALSE
	item_flags = DROPDEL
	slot_flags = NONE
	coverage = 50
	ballistic_rating = 50
	resistance_flags = NONE
	anvilrepair = null
	sellprice = 0
	parrysound = list('modular_ww2/sound/changeling/splat.ogg')
	/// Hits left before it falls apart.
	var/remaining_uses = 3

/// Counts hits, not damage.
/obj/item/rogueweapon/shield/changeling/take_damage(damage_amount, damage_type = BRUTE, damage_flag = "", sound_effect = TRUE, attack_dir, armor_penetration = 0, object_damage_multiplier = 1)
	if(damage_amount < 0 || QDELETED(src))
		return
	remaining_uses--
	if(remaining_uses >= 1)
		return
	var/mob/living/body = loc
	if(istype(body))
		body.visible_message(span_warning("With a sickening crunch, [body] reforms [body.p_their()] shield into an arm!"), span_notice("We assimilate our shield into our body."), span_hear("I hear organic matter ripping and tearing!"))
	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(qdel), src), 0)

// ---------- Suits grown from skin

/datum/action/changeling/suit
	category = "combat"
	req_stat = CONSCIOUS
	var/suit_type
	var/helmet_type
	var/suit_name = "armor"
	var/recharge_slowdown = 0
	/// Whether we are paying the upkeep right now.
	var/upkeep = FALSE

/datum/action/changeling/suit/Remove(mob/remove_from)
	cast_off(remove_from)
	return ..()

/datum/action/changeling/suit/try_to_sting(mob/living/user, mob/living/victim)
	if(cast_off(user))
		return
	return ..()

/datum/action/changeling/suit/proc/set_upkeep(new_upkeep)
	if(upkeep == new_upkeep)
		return
	upkeep = new_upkeep
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(changeling)
		changeling.chem_recharge_slowdown += upkeep ? recharge_slowdown : -recharge_slowdown

/// Sheds whatever is left of the suit. Returns TRUE if there was any.
/datum/action/changeling/suit/proc/cast_off(mob/living/carbon/human/body)
	set_upkeep(FALSE)
	if(!istype(body))
		return FALSE
	. = FALSE
	if(suit_type && istype(body.wear_armor, suit_type))
		qdel(body.wear_armor)
		. = TRUE
	if(helmet_type && istype(body.head, helmet_type))
		qdel(body.head)
		. = TRUE
	if(!.)
		return
	body.visible_message(span_warning("[body] casts off [body.p_their()] [suit_name]!"), span_warning("We cast off our [suit_name]."), span_hear("I hear organic matter ripping and tearing!"))
	playsound(body, 'modular_ww2/sound/changeling/splat.ogg', 50, TRUE)
	body.regenerate_icons()

/datum/action/changeling/suit/sting_action(mob/living/user, mob/living/victim)
	var/mob/living/carbon/human/body = user
	if(suit_type && body.wear_armor && !body.dropItemToGround(body.wear_armor))
		body.balloon_alert(body, "body occupied!")
		return FALSE
	if(helmet_type && body.head && !body.dropItemToGround(body.head))
		body.balloon_alert(body, "head occupied!")
		return FALSE
	if(suit_type)
		body.equip_to_slot(new suit_type(body), SLOT_ARMOR, TRUE)
	if(helmet_type)
		body.equip_to_slot(new helmet_type(body), SLOT_HEAD, TRUE)
	set_upkeep(TRUE)
	playsound(body, 'modular_ww2/sound/changeling/blobattack.ogg', 30, TRUE)
	return TRUE

// ---------- Chitinous Armor

/datum/action/changeling/suit/armor
	name = "Chitinous Armor"
	desc = "We turn our skin into tough chitin to protect us from damage. Costs 20 chemicals."
	helptext = "Upkeep of the armor requires a low expenditure of chemicals. The armor protects like steel against blades and like sacrificial armor against bullets, and covers us from head to toe. Whatever we wore there falls to the ground. Cannot be used in lesser form."
	button_icon_state = "chitinous_armor"
	chemical_cost = 20
	dna_cost = 1
	recharge_slowdown = 0.125
	suit_type = /obj/item/clothing/suit/roguetown/armor/changeling_chitin
	helmet_type = /obj/item/clothing/head/roguetown/helmet/changeling_chitin

/datum/action/changeling/suit/armor/sting_action(mob/living/user, mob/living/victim)
	. = ..()
	if(.)
		user.visible_message(span_warning("[user]'s flesh turns black, quickly transforming into a hard, chitinous mass!"), span_warning("We harden our flesh, creating a suit of armor!"), span_hear("I hear organic matter ripping and tearing!"))

/obj/item/clothing/suit/roguetown/armor/changeling_chitin
	name = "chitinous mass"
	desc = "A tough, hard covering of black chitin."
	icon = CHANGELING_ITEM_ICON
	mob_overlay_icon = CHANGELING_WORN_ICON
	icon_state = "lingarmor"
	item_state = "lingarmor"
	item_flags = DROPDEL
	body_parts_covered = CHEST|GROIN|VITALS|ARMS|HANDS|LEGS|FEET
	flags_inv = HIDEBOOB|HIDETAIL|HIDECROTCH
	armor = ARMOR_CHITIN
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR
	armor_class = ARMOR_CLASS_NONE
	max_integrity = ARMOR_INT_HELMET_HEAVY_STEEL
	resistance_flags = FIRE_PROOF|ACID_PROOF
	allowed_race = null
	sleeved = null
	sleevetype = null
	boobed = FALSE
	smeltresult = null
	anvilrepair = null
	sellprice = 0
	experimental_onhip = FALSE

/obj/item/clothing/suit/roguetown/armor/changeling_chitin/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CHANGELING_TRAIT)

/// Armor sits one pixel higher on men, so their boots get an extra row.
/obj/item/clothing/suit/roguetown/armor/changeling_chitin/worn_overlays(isinhands = FALSE, icon_file)
	. = ..()
	var/mob/living/carbon/human/body = loc
	if(isinhands || !istype(body) || body.gender != MALE)
		return
	var/mutable_appearance/boots = mutable_appearance(CHANGELING_WORN_ICON, "lingarmor_feet")
	boots.pixel_y = -1
	LAZYADD(., boots)

/obj/item/clothing/head/roguetown/helmet/changeling_chitin
	name = "chitinous mass"
	desc = "A tough, hard covering of black chitin with transparent chitin in front."
	icon = CHANGELING_ITEM_ICON
	mob_overlay_icon = CHANGELING_WORN_ICON
	icon_state = "lingarmorhelmet"
	item_state = "lingarmorhelmet"
	item_flags = DROPDEL
	body_parts_covered = FULL_HEAD|NECK
	flags_inv = HIDEEARS|HIDEHAIR|HIDEFACIALHAIR|HIDEFACE|HIDESNOUT
	flags_cover = HEADCOVERSEYES|HEADCOVERSMOUTH
	armor = ARMOR_CHITIN
	ballistic_rating = WW2_RATING_SACRIFICIAL
	ballistic_wear_mult = WW2_SACRIFICIAL_WEAR
	armor_class = ARMOR_CLASS_NONE
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	resistance_flags = FIRE_PROOF|ACID_PROOF
	allowed_race = null
	smeltresult = null
	anvilrepair = null
	sellprice = 0
	worn_x_dimension = 32
	worn_y_dimension = 32
	experimental_inhand = FALSE
	experimental_onhip = FALSE

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NODROP, CHANGELING_TRAIT)

// ---------- Hive Head

/datum/action/changeling/suit/hive_head
	name = "Hive Head"
	desc = "We coat our head in a waxy outer coating similar to a bee hive, which can be used to manufacture bees to attack our enemies. Costs 15 chemicals."
	helptext = "While the hive head does not provide much in the way of armor, it lets us send out six bees every 30 seconds. Liquids can be poured inside the hive to cause all bees released to inject them."
	button_icon_state = "hive_head"
	chemical_cost = 15
	dna_cost = 2
	suit_name = "hive head"
	helmet_type = /obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive
	name = "hive head"
	desc = "A strange, waxy outer coating covering your head. Gives you tinnitus."
	icon_state = "hivehead"
	item_state = "hivehead"
	armor = ARMOR_CLOTHING
	ballistic_rating = 10
	ballistic_wear_mult = 1
	max_integrity = 100
	var/datum/action/changeling_bees/release

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive/Initialize(mapload)
	. = ..()
	create_reagents(50)
	release = new(src)

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive/Destroy()
	QDEL_NULL(release)
	return ..()

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(slot == SLOT_HEAD)
		release.Grant(user)

/obj/item/clothing/head/roguetown/helmet/changeling_chitin/hive/attackby(obj/item/tool, mob/living/user, params)
	if(istype(tool, /obj/item/reagent_containers/glass) && tool.reagents?.total_volume)
		var/obj/item/reagent_containers/glass/vessel = tool
		var/poured = vessel.reagents.trans_to(src, vessel.amount_per_transfer_from_this, transfered_by = user)
		if(poured)
			to_chat(user, span_notice("I pour [poured] unit\s into [src]."))
		else
			to_chat(user, span_warning("[src] is full."))
		return TRUE
	return ..()

/datum/action/changeling_bees
	name = "Release Bees"
	desc = "Release a group of bees to attack all other lifeforms."
	background_icon = CHANGELING_ACTION_ICON
	background_icon_state = "bg_changeling"
	button_icon = CHANGELING_ACTION_ICON
	button_icon_state = "hive_head"
	check_flags = AB_CHECK_CONSCIOUS
	var/next_use = 0

/datum/action/changeling_bees/Trigger(trigger_flags)
	. = ..()
	if(!.)
		return
	if(world.time < next_use)
		owner.balloon_alert(owner, "[CEILING((next_use - world.time) / 10, 1)] seconds!")
		return FALSE
	next_use = world.time + 30 SECONDS
	owner.visible_message(span_warning("[owner]'s head begins to buzz as bees begin to pour out!"), span_warning("We release the bees."), span_hear("I hear a loud buzzing sound!"))
	playsound(owner, 'modular_ww2/sound/changeling/bee_swarm.ogg', 60, TRUE)
	var/obj/item/hive = target
	for(var/i in 1 to 6)
		var/mob/living/simple_animal/hostile/changeling_bee/bee = new(owner.drop_location())
		bee.friends += owner.name
		bee.faction = list("changeling_hive_[REF(owner)]")
		if(length(hive.reagents?.reagent_list))
			var/datum/reagent/picked = pick(hive.reagents.reagent_list)
			bee.venom = picked.type
