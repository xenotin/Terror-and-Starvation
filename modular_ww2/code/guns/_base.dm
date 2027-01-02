// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/**
 * Parent of every ported modern firearm.
 *
 * Kept apart from /obj/item/gun/ballistic on purpose: Ratwood's bows, crossbows, slings and
 * runelocks descend from that type, so nothing here may be moved up into it.
 */
/obj/item/gun/ballistic/modern
	name = "modern firearm"
	desc = "You should not be seeing this. Tell a coder."
	icon = 'modular_ww2/icons/guns_32.dmi'
	icon_state = "springfield"
	item_state = "springfield"
	lefthand_file = 'modular_ww2/icons/inhand_left.dmi'
	righthand_file = 'modular_ww2/icons/inhand_right.dmi'
	mob_overlay_icon = 'modular_ww2/icons/onback.dmi'
	experimental_inhand = FALSE
	experimental_onhip = FALSE
	experimental_onback = FALSE
	obj_flags = UNIQUE_RENAME
	internal_magazine = TRUE
	empty_indicator = TRUE
	/// For clubbing people with it. Must be set: a null skill crashes Ratwood's melee accuracy check.
	associated_skill = /datum/skill/combat/maces
	/// Heard by players 8 to 60 tiles away.
	var/list/dist_fire_sound = WW2_SOUND_DISTANT_MEDIUM
	/// Base volume of the distant report.
	var/far_volume = 50
	/// Needs the other hand to be empty to fire.
	var/longarm = FALSE

/obj/item/gun/ballistic/modern/examine(mob/user)
	. = ..()
	var/rounds = get_ammo()
	. += "It has [rounds] [cartridge_wording]\s in it."
	if(!internal_magazine)
		. += magazine ? "The magazine can be pulled out with an empty hand." : "It has no magazine."
	if(chambered)
		. += "A [chambered.BB ? "live" : "spent"] one is in the chamber."
	if(magazine)
		var/obj/item/ammo_casing/casing = magazine.ammo_type
		. += ww2_round_summary(initial(casing.projectile_type))
	if(can_jam)
		. += "It is [get_condition_text()]."
	if(jammed)
		. += span_danger("It's jammed! Rack it to clear it.")
	if(full_auto)
		. += "Hold the button down to keep firing."
	if(isliving(user))
		var/mob/living/shooter = user
		. += shooter.get_marksmanship_text()

/// The empty sprites are whole guns. Laid over the loaded one, as the parent does it, the magazine and closed action still showed.
/obj/item/gun/ballistic/modern/update_icon()
	. = ..()
	if(QDELETED(src))
		return
	var/new_state = initial(icon_state)
	if(!chambered && empty_indicator)
		cut_overlays()
		new_state += "_empty"
	if(!magazine && !internal_magazine)
		new_state += "_nomag"
	icon_state = new_state

/// The worn sprites only exist for the plain state.
/obj/item/gun/ballistic/modern/build_worn_icon(default_layer = 0, default_icon_file = null, isinhands = FALSE, femaleuniform = NO_FEMALE_UNIFORM, override_state = null, female = FALSE, customi = null, sleeveindex, boobed_overlay = FALSE, icon/clip_mask = null)
	if(!isinhands && !override_state)
		override_state = initial(icon_state)
	if(!isinhands) // the cloak slot asks for sprites fitted to the wearer's body, which guns don't have
		female = FALSE
		customi = null
		boobed_overlay = FALSE
	return ..()

/// TRUE for what can hang in the cloak slot without being a cloak.
/obj/item/proc/slings_in_cloak_slot()
	return FALSE

/// Any gun that goes on the back can be slung in the cloak slot too. Handguns go on the hip, and have no sprite for this.
/// The extra brackets matter: ITEM_SLOT_BACK is two flags joined without any, which made this TRUE for every gun.
/obj/item/gun/ballistic/modern/slings_in_cloak_slot()
	return !!(slot_flags & (ITEM_SLOT_BACK))

/obj/item/gun/ballistic/modern/can_shoot()
	return !jammed && !!chambered?.BB

/// Aiming at someone within arm's reach shoots them, rather than swinging the gun at them.
/obj/item/gun/ballistic/modern/pre_attack(atom/A, mob/living/user, params)
	. = ..()
	if(. || !isliving(A) || !user?.used_intent?.tranged)
		return
	afterattack(A, user, TRUE, params)
	return TRUE

/obj/item/gun/ballistic/modern/afterattack(atom/target, mob/living/user, flag, params)
	if(skip_release_shot)
		skip_release_shot = FALSE
		return
	if(longarm && istype(user) && user.used_intent?.tranged && user.get_inactive_held_item() && !(target in user.contents))
		to_chat(user, span_warning("I can't fire [src] one-handed!"))
		return
	return ..()

/obj/item/gun/ballistic/modern/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(jammed)
		shoot_with_empty_chamber(user)
		return FALSE
	if(!zone_override && check_for_jam(user)) // a finishing shot never jams
		return FALSE
	return ..()

/obj/item/gun/ballistic/modern/shoot_live_shot(mob/living/user, pointblank = 0, mob/pbtarget = null, message = 1)
	. = ..()
	if(can_jam)
		condition = max(condition - condition_wear, 0)
	add_shake()
	show_muzzle_effects(user, pbtarget)
	ww2_distant_report(user, dist_fire_sound, far_volume)

/obj/item/gun/ballistic/modern/eject_magazine(mob/user, display_message = TRUE, obj/item/ammo_box/magazine/tac_load = null)
	playsound(src, eject_sound, eject_sound_volume, eject_sound_vary)
	return ..()

/obj/item/gun/ballistic/modern/insert_magazine(mob/user, obj/item/ammo_box/magazine/AM, display_message = TRUE)
	. = ..()
	if(. && !chambered)
		to_chat(user, span_notice("I still need to rack [src]."))

/// Lets players beyond normal hearing range know there is a firefight.
/proc/ww2_distant_report(atom/source, list/sounds, volume)
	var/turf/epicenter = get_turf(source)
	if(!epicenter || !length(sounds))
		return
	var/frequency = get_rand_frequency()
	for(var/mob/listener as anything in GLOB.player_list)
		var/turf/listener_turf = get_turf(listener)
		if(listener_turf?.z != epicenter.z)
			continue
		var/distance = get_dist(listener_turf, epicenter)
		if(distance < 8 || distance > 60)
			continue
		listener.playsound_local(listener_turf, pick(sounds), distance <= 30 ? volume + 40 : volume, TRUE, frequency)

/**
 * Guns worked by hand or by recoil: rifles, pistols and shotguns.
 * With semi_auto off, the spent case stays put until the action is worked.
 */
/obj/item/gun/ballistic/modern/action
	bolt_type = BOLT_TYPE_LOCKING
	semi_auto = FALSE
	casing_ejector = TRUE
	cartridge_wording = "bullet"
	can_parry = TRUE
	longarm = TRUE
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK
	dry_fire_sound = 'modular_ww2/sound/gun_empty.ogg'
	/// Played when the action is worked by hand.
	var/pump_sound = 'modular_ww2/sound/riflecock.ogg'
	/// world.time at which the action can be worked again.
	var/next_pump = 0
	/// Working the action does not delay the next click.
	var/slamfire = FALSE

/obj/item/gun/ballistic/modern/action/attack_self(mob/living/user)
	if(jammed)
		clear_jam(user)
		return
	if(next_pump > world.time)
		return
	next_pump = world.time + (HAS_TRAIT(user, TRAIT_FUSILIER) ? 2 : 8)
	pump(user)
	if(!slamfire)
		user.changeNext_move(CLICK_CD_FAST)

/// Throws out whatever is chambered and loads the next round.
/obj/item/gun/ballistic/modern/action/proc/pump(mob/living/user)
	user.visible_message(span_warning("[user] racks [src]."), span_warning("I rack [src]."))
	playsound(user, pump_sound, 60, TRUE)
	if(chambered)
		chambered.forceMove(drop_location())
		chambered.bounce_away()
		chambered = null
	chamber_round()
	bolt_locked = FALSE
	update_icon()

/obj/item/gun/ballistic/modern/action/rifle
	name = "rifle"
	force = 15
	slowdown = 0.2
	wdefense = 3 // Temperance has 10, which made a rifle the best parrying weapon in the game
	fire_sound = WW2_SOUND_RIFLE
	load_sound = 'modular_ww2/sound/rifleload.ogg'
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/action/pistol
	name = "pistol"
	icon_state = "luger"
	item_state = "luger"
	force = 15
	slowdown = 0.2
	wdefense = 1
	fire_sound = WW2_SOUND_PISTOL
	load_sound = 'modular_ww2/sound/pistol_magin.ogg'
	possible_item_intents = list(/datum/intent/shoot/modern/rifle, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/action/shotgun
	name = "shotgun"
	icon_state = "risvshot"
	item_state = "risvshot"
	bolt_type = BOLT_TYPE_STANDARD
	force = 15
	slowdown = 0.3
	cartridge_wording = "shell"
	fire_sound = WW2_SOUND_SHOTGUN
	pump_sound = 'modular_ww2/sound/shotgunpump.ogg'
	load_sound = WW2_SOUND_SHELL_INSERT
	possible_item_intents = list(/datum/intent/shoot/modern/shotgun, INTENT_GENERIC)

/// Cylinder and break-action guns. Rounds stay in the gun, spent or not, until replaced or emptied by hand.
/obj/item/gun/ballistic/modern/revolver
	name = "revolver"
	icon_state = "revolver"
	item_state = "revolver"
	bolt_type = BOLT_TYPE_NO_BOLT
	casing_ejector = FALSE
	tac_reloads = FALSE
	bolt_wording = "primer"
	fire_sound_volume = 90
	fire_sound = WW2_SOUND_REVOLVER
	dist_fire_sound = WW2_SOUND_DISTANT_LIGHT
	load_sound = WW2_SOUND_REVOLVER_INSERT
	dry_fire_sound = 'modular_ww2/sound/revolver_dryfire.ogg'
	slot_flags = ITEM_SLOT_HIP
	possible_item_intents = list(/datum/intent/shoot/modern/revolver, INTENT_GENERIC)

/obj/item/gun/ballistic/modern/revolver/chamber_round(keep_bullet = TRUE)
	chambered = magazine?.get_round(TRUE)

/obj/item/gun/ballistic/modern/revolver/get_ammo(countchambered = FALSE)
	return magazine ? magazine.ammo_count() : 0

/obj/item/gun/ballistic/modern/revolver/shoot_with_empty_chamber(mob/living/user)
	. = ..()
	chamber_round() // turn the cylinder

/obj/item/gun/ballistic/modern/revolver/attackby(obj/item/A, mob/user, params)
	// The spent case is still in the cylinder, so let the magazine swap it out instead of the gun dropping it twice.
	if((istype(A, /obj/item/ammo_casing) || istype(A, /obj/item/ammo_box)) && chambered && !chambered.BB)
		chambered = null
	return ..()
