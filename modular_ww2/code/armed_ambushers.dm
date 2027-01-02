// A few of the people who ambush travellers carry a small gun. They shoot while closing in, and fight as usual once it is empty.
// How many is GLOB.armed_ambusher_pct in code/modules/mob/living/ambush.dm.
// The same goes for the raiders of a blockade contract, see the bottom of this file.

/// Nothing bigger than 9mm.
GLOBAL_LIST_INIT(ww2_ambusher_guns, list(
	/obj/item/gun/ballistic/modern/revolver/mercy = 3,
	/obj/item/gun/ballistic/modern/revolver/snub = 3,
	/obj/item/gun/ballistic/modern/action/pistol/jackal = 2,
	/obj/item/gun/ballistic/modern/action/pistol/harland = 2,
	/obj/item/gun/ballistic/modern/action/pistol/offiseroluger = 1,
	/obj/item/gun/ballistic/modern/action/pistol/luger = 1,
))

/// Chance for each raider of a blockade contract to carry a small gun.
GLOBAL_VAR_INIT(armed_blockader_pct, 10)

/// For those raiders. Only calibers below 9mm.
GLOBAL_LIST_INIT(ww2_blockader_guns, list(
	/obj/item/gun/ballistic/modern/revolver/mercy = 1,
	/obj/item/gun/ballistic/modern/revolver/snub = 1,
	/obj/item/gun/ballistic/modern/action/pistol/jackal = 1,
))

/// Too dumb or too dead for guns. Includes everything below these.
GLOBAL_LIST_INIT(ww2_gunless_ambushers, typecacheof(list(
	/mob/living/carbon/human/species/skeleton,
	/mob/living/carbon/human/species/dwarfskeleton,
	/mob/living/carbon/human/species/goblin,
	/mob/living/carbon/human/species/npc/deadite,
)))

/mob/living/carbon/human
	/// Gun of an armed ambusher, hidden in their clothes. It falls out when they die.
	var/obj/item/gun/ballistic/modern/ambusher_gun
	/// They have pulled it out, and everybody was warned.
	var/ambusher_gun_drawn = FALSE
	/// world.time at which they can shoot again.
	var/ambusher_next_shot = 0

/mob/living/carbon/human/Destroy()
	QDEL_NULL(ambusher_gun)
	return ..()

/// Called for everyone who spawns in an ambush or a blockade. Most come away with nothing.
/mob/living/carbon/human/proc/roll_ambusher_gun(chance = GLOB.armed_ambusher_pct, list/guns = GLOB.ww2_ambusher_guns)
	if(ambusher_gun || is_type_in_typecache(src, GLOB.ww2_gunless_ambushers) || !prob(chance))
		return
	var/gun_type = pickweight(guns)
	ambusher_gun = new gun_type(src)
	ambusher_gun.condition = rand(12, 30) // "filthy", so it jams a lot
	ambusher_gun.set_crown_stamp(FALSE)
	adjust_skillrank_up_to(/datum/skill/combat/firearms, SKILL_LEVEL_NOVICE, TRUE)
	RegisterSignal(src, COMSIG_MOB_DEATH, PROC_REF(on_ambusher_death))

/mob/living/carbon/human/proc/on_ambusher_death(datum/source, gibbed)
	SIGNAL_HANDLER
	UnregisterSignal(src, COMSIG_MOB_DEATH)
	INVOKE_ASYNC(src, PROC_REF(drop_ambusher_gun))

/mob/living/carbon/human/proc/drop_ambusher_gun()
	var/obj/item/gun/ballistic/modern/dropped_gun = ambusher_gun
	ambusher_gun = null
	var/turf/ground = get_turf(src)
	if(QDELETED(dropped_gun) || !ground)
		return
	dropped_gun.remove_all_rounds()
	dropped_gun.condition = min(dropped_gun.condition, 30)
	dropped_gun.jammed = FALSE
	dropped_gun.forceMove(ground)
	visible_message(span_notice("[dropped_gun] clatters to the ground beside [src]."))

/// Deletes every round in the gun, chambered or not. A removable magazine stays in it, empty.
/obj/item/gun/ballistic/modern/proc/remove_all_rounds()
	var/list/rounds = magazine ? magazine.stored_ammo.Copy() : list()
	if(chambered)
		rounds |= chambered
	chambered = null
	magazine?.stored_ammo.Cut()
	for(var/obj/item/ammo_casing/round in rounds)
		qdel(round)
	magazine?.update_icon()
	update_icon()

/mob/living/carbon/human/handle_combat()
	if(ambusher_gun && mode == NPC_AI_HUNT && try_ambusher_shot())
		return TRUE
	return ..()

/// Spends the turn on the gun. FALSE if they should fight by hand instead.
/mob/living/carbon/human/proc/try_ambusher_shot()
	if(client || !target || world.time < ambusher_next_shot || IsStandingStill() || pulledby || !should_target(target))
		return FALSE
	if(!ambusher_gun.jammed && !ambusher_gun.can_shoot())
		return FALSE // out of ammunition
	if(!has_clear_shot(target))
		return FALSE
	face_atom(target)
	if(!ambusher_gun_drawn)
		ambusher_gun_drawn = TRUE
		ambusher_next_shot = world.time + 2 SECONDS
		playsound(src, 'modular_ww2/sound/pistol_cock.ogg', 80, TRUE)
		visible_message(span_userdanger("[src] pulls out \a [ambusher_gun]!"))
		return TRUE
	if(ambusher_gun.jammed)
		ambusher_gun.jammed = FALSE
		ambusher_next_shot = world.time + 3 SECONDS
		playsound(src, 'modular_ww2/sound/is12/unjam.ogg', 60, TRUE)
		visible_message(span_warning("[src] hammers at [ambusher_gun] until the jam comes loose!"))
		return TRUE
	ambusher_next_shot = world.time + rand(3 SECONDS, 5 SECONDS)
	ambusher_gun.process_fire(target, src)
	return TRUE

/// Two to seven tiles away on this level, with no wall, tree or friend in between.
/mob/living/carbon/human/proc/has_clear_shot(mob/living/victim)
	var/turf/from_turf = get_turf(src)
	var/turf/to_turf = get_turf(victim)
	if(!from_turf || !to_turf || from_turf.z != to_turf.z)
		return FALSE
	var/distance = get_dist(from_turf, to_turf)
	if(distance < 2 || distance > 7)
		return FALSE
	for(var/turf/between as anything in getline(from_turf, to_turf))
		if(between == from_turf || between == to_turf)
			continue
		if(between.density || between.opacity)
			return FALSE
		for(var/atom/movable/obstacle as anything in between)
			if(isliving(obstacle))
				var/mob/living/bystander = obstacle
				if(faction_check_mob(bystander))
					return FALSE
			else if(obstacle.density)
				return FALSE
	return TRUE

/// Called for each person a kill contract spawns.
/datum/quest/kill/proc/arm_spawned_human(mob/living/carbon/human/spawned_human)
	return

/datum/quest/kill/blockade_defense/arm_spawned_human(mob/living/carbon/human/spawned_human)
	spawned_human.roll_ambusher_gun(GLOB.armed_blockader_pct, GLOB.ww2_blockader_guns)
	spawned_human.roll_raider_armor()

/// A contract of its own that only borrows the blockade's waves.
/datum/quest/kill/blockade_defense/hoard_recovery/arm_spawned_human(mob/living/carbon/human/spawned_human)
	return
