// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.
// Machines that carry guns. They fire the same bullets as players' guns and drop ammunition when destroyed.
// How often they ambush travellers is GLOB.robot_ambush_pct in code/modules/mob/living/ambush.dm.

/// Armed with nothing but its fists.
/mob/living/simple_animal/hostile/rogue/robot
	name = "STRANGER"
	desc = "A lithe, springy thing."
	icon = 'modular_ww2/icons/robots/mech_infantry.dmi'
	icon_state = "EB-scout"
	icon_living = "EB-scout"
	icon_dead = "EB-scout_dead"
	pixel_x = -16
	gender = NEUTER
	speech_span = SPAN_ROBOT
	mob_biotypes = MOB_ROBOTIC|MOB_HUMANOID
	robust_searching = 1
	turns_per_move = 1
	move_to_delay = 3
	STACON = 12
	STASTR = 10
	STASPD = 7
	STAWIL = 12
	maxHealth = 210
	health = 210
	harm_intent_damage = 10
	melee_damage_lower = 10
	melee_damage_upper = 25
	melee_cooldown = CLICK_CD_MELEE
	vision_range = 7
	aggro_vision_range = 9
	retreat_distance = 0
	minimum_distance = 0
	limb_destroyer = 1
	base_intents = list(/datum/intent/hit)
	attack_verb_continuous = "bashes"
	attack_verb_simple = "bash"
	attack_sound = 'sound/blank.ogg'
	mob_can_parry = TRUE
	d_intent = INTENT_PARRY
	defprob = 50
	speak_emote = list("computes")
	loot = list(/obj/item/natural/bone, /obj/item/natural/bone, /obj/item/natural/bone, /obj/item/skull)
	faction = list("undead")
	footstep_type = FOOTSTEP_MOB_HEAVY
	del_on_death = FALSE
	can_have_ai = FALSE // the ai_controller does the thinking
	AIStatus = AI_OFF
	ai_controller = /datum/ai_controller/deepone

/mob/living/simple_animal/hostile/rogue/robot/get_sound(input)
	switch(input)
		if("aggro")
			return pick('modular_ww2/sound/robots/robot_aggro1.ogg', 'modular_ww2/sound/robots/robot_aggro2.ogg', 'modular_ww2/sound/robots/robot_aggro3.ogg')
		if("pain")
			return pick('modular_ww2/sound/robots/robopain1.ogg', 'modular_ww2/sound/robots/robopain2.ogg', 'modular_ww2/sound/robots/robopain3.ogg')
		if("death")
			return pick('modular_ww2/sound/robots/death1.ogg', 'modular_ww2/sound/robots/death2.ogg')
		if("idle")
			return pick('modular_ww2/sound/robots/idle1.ogg', 'modular_ww2/sound/robots/idle2.ogg', 'modular_ww2/sound/robots/idle3.ogg', 'modular_ww2/sound/robots/idle4.ogg')

/mob/living/simple_animal/hostile/rogue/robot/apply_damage(damage = 0, damagetype = BRUTE, def_zone = null, blocked = FALSE, forced = FALSE, spread_damage = FALSE)
	. = ..()
	if(. && stat != DEAD && damage > 5 && prob(damage))
		emote("pain")

/// The smallest: a pistol bolted to its side.
/mob/living/simple_animal/hostile/rogue/robot/gunner
	desc = "A lithe, springy thing. It has a gun attached to the side."
	icon_state = "EB-scout_MG"
	icon_living = "EB-scout_MG"
	projectiletype = /obj/projectile/bullet/modern/a9mm
	projectilesound = 'modular_ww2/sound/pistol1.ogg'
	ranged = TRUE
	retreat_distance = 2
	minimum_distance = 5
	ranged_cooldown_time = 6 SECONDS
	check_friendly_fire = TRUE
	loot = list(
		/obj/item/ammo_box/modern/clip/pistol,
		/obj/item/ammo_box/modern/clip/pistol,
		/obj/item/ammo_box/modern/clip/pistol,
	)
	ai_controller = /datum/ai_controller/stranger
	/// Size of the flash and smoke, and how hard each shot is on the ears. See muzzle_blast in code/guns/gun_effects.dm.
	var/muzzle_blast = 1
	/// Gunfire heard by players 8 to 60 tiles away.
	var/list/dist_fire_sound = WW2_SOUND_DISTANT_MEDIUM
	/// world.time before which no more smoke is made.
	var/next_smoke = 0

/mob/living/simple_animal/hostile/rogue/robot/gunner/rifle
	desc = "A hulking, mechanical thing. It doesn't like the look on your mug."
	icon_state = "gunnerknight"
	icon_living = "gunnerknight"
	icon_dead = "gunnerknight_dead"
	projectiletype = /obj/projectile/bullet/modern/a762
	projectilesound = 'modular_ww2/sound/la_fire.ogg'
	ranged_cooldown_time = 4 SECONDS
	muzzle_blast = 1.5
	loot = list(
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
	)

/mob/living/simple_animal/hostile/rogue/robot/gunner/shotgun
	name = "IMITATION"
	desc = "A hulking, mechanical beast. It doesn't seem too happy to see you."
	icon_state = "shotgunknight"
	icon_living = "shotgunknight"
	icon_dead = "shotgunknight_dead"
	projectiletype = /obj/projectile/bullet/modern/shotgun_slug
	projectilesound = 'modular_ww2/sound/robots/shotgun2.ogg'
	ranged_cooldown_time = 4 SECONDS
	muzzle_blast = 2
	loot = list(
		/obj/item/ammo_box/modern/handful/shotgun,
		/obj/item/ammo_box/modern/handful/shotgun,
		/obj/item/ammo_box/modern/handful/shotgun/buckshot,
	)

/// A boss. Too deadly for random ambushes: place it on a map or spawn it.
/mob/living/simple_animal/hostile/rogue/robot/gunner/boss
	name = "BEAST"
	desc = "The metaphorical father of most STRANGERS. This one has two machine guns."
	icon_state = "beast"
	icon_living = "beast"
	icon_dead = "beast_dead"
	maxHealth = 1300
	health = 1300
	harm_intent_damage = 65
	melee_damage_lower = 65
	melee_damage_upper = 75
	projectiletype = /obj/projectile/bullet/modern/a762
	projectilesound = 'modular_ww2/sound/robots/hmg_fire.ogg'
	rapid = 4
	rapid_fire_delay = 2
	ranged_cooldown_time = 4 SECONDS
	muzzle_blast = 1.5
	loot = list(
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
		/obj/item/ammo_box/modern/handful/rifle,
	)

/// Replaces the parent, which never says where on the body it aims. Armor and gunshot wounds both need to know.
/mob/living/simple_animal/hostile/rogue/robot/gunner/Shoot(atom/targeted_atom)
	if(stat == DEAD || !isturf(loc) || QDELETED(targeted_atom) || !projectiletype) // a contract keeps them inside a spawner until someone comes
		return
	var/turf/muzzle_turf = get_turf(src)
	if(!muzzle_turf || targeted_atom == muzzle_turf || targeted_atom == src)
		return
	face_atom(targeted_atom)
	playsound(src, projectilesound, 100, TRUE)
	var/with_smoke = world.time >= next_smoke
	if(with_smoke)
		next_smoke = world.time + 3
	show_gun_blast(targeted_atom, muzzle_blast, with_smoke)
	ww2_distant_report(src, dist_fire_sound, 50)
	var/obj/projectile/bullet = new projectiletype(muzzle_turf)
	bullet.firer = src
	bullet.fired_from = src
	bullet.def_zone = ran_zone(BODY_ZONE_CHEST, 50) // half to the chest, the rest mostly to arms and legs
	bullet.preparePixelProjectile(targeted_atom, src, null, bullet.spread ? rand(-bullet.spread, bullet.spread) : 0)
	bullet.fire()
	return bullet

/datum/ai_controller/stranger
	movement_delay = SKELETON_MOVEMENT_SPEED * 1.2
	blackboard = list(
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic()
	)
	planning_subtrees = list(
		/datum/ai_planning_subtree/being_a_minion,
		/datum/ai_planning_subtree/target_retaliate,
		/datum/ai_planning_subtree/basic_ranged_attack_subtree,
		/datum/ai_planning_subtree/simple_find_target/closest,
	)
	idle_behavior = /datum/idle_behavior/idle_random_walk

/// One to three machines for an ambush, as a list of types.
/proc/get_robot_ambush_squad()
	var/static/list/possible_machines = list(
		/mob/living/simple_animal/hostile/rogue/robot/gunner,
		/mob/living/simple_animal/hostile/rogue/robot/gunner/rifle,
		/mob/living/simple_animal/hostile/rogue/robot/gunner/shotgun,
	)
	var/list/squad = list()
	for(var/i in 1 to rand(1, 3))
		squad += pick(possible_machines)
	return squad
