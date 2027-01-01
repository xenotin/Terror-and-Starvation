// The PILLBOX: a bunker carried by living meat. A very rare ambush, see GLOB.pillbox_ambush_pct in code/modules/mob/living/ambush.dm.
// It fights with its hands as hard as a dragon bites, and now and then fires an artillery shell.

/// How often it considers firing a shell, and how likely it is to go through with it.
#define PILLBOX_SHELL_INTERVAL (7 SECONDS)
#define PILLBOX_SHELL_CHANCE 50
/// Time between the shot and the impact.
#define PILLBOX_SHELL_FLIGHT (1.5 SECONDS)
/// The shell lands on a random tile this close to where the target stood. It hits everything within one tile of that.
#define PILLBOX_SHELL_SCATTER 2
/// Share of the chest's health that the blast burns away through any armor. 85% leaves a healthy person at 10 health out of 100.
/// Bruises alone never kill a person in this codebase, burns to the chest do.
#define PILLBOX_SHELL_BURN 0.85
/// Fragments that hit everyone in the blast. Steel and better stops them, so this is what kills the unarmored.
#define PILLBOX_SHELL_FRAGMENTS 4
#define PILLBOX_SHELL_SOUNDS list('modular_ww2/sound/explosives/arty1.ogg', 'modular_ww2/sound/explosives/arty2.ogg', 'modular_ww2/sound/explosives/arty3.ogg', 'modular_ww2/sound/explosives/arty4.ogg', 'modular_ww2/sound/explosives/arty5.ogg', 'modular_ww2/sound/explosives/arty6.ogg')
/// It sounds its horn when it first notices someone, and then this often while it hunts. Has nothing to do with the shells.
#define PILLBOX_HORN_INTERVAL (15 SECONDS)
/// The horn is slowed down or sped up by up to this many percent, so no two sound the same.
#define PILLBOX_HORN_VARIATION 25
/// THE BARRAGE. It stands still and calls a salvo down around its target. First this long after it wakes up, then this often.
#define PILLBOX_BARRAGE_FIRST (20 SECONDS)
#define PILLBOX_BARRAGE_INTERVAL (45 SECONDS)
/// Between the announcement and the shells appearing overhead.
#define PILLBOX_BARRAGE_WARNING (3 SECONDS)
#define PILLBOX_BARRAGE_SHELLS 8
/// They land up to this many tiles from the target.
#define PILLBOX_BARRAGE_SCATTER 5
/// How far their shrapnel flies. Only the barrage's shells have any.
#define PILLBOX_BARRAGE_SHRAPNEL 4
/// Everyone this close sees the announcement and hears the guns.
#define PILLBOX_BARRAGE_NOTICE 60
/// Everyone this close hears the foghorn at full volume.
#define PILLBOX_HORN_RANGE 20
/// How many tiles away its footsteps can be heard, fading with distance. A screen reaches about 7.
#define PILLBOX_STOMP_RANGE 25

/mob/living/simple_animal/hostile/rogue/pillbox
	name = "PILLBOX"
	desc = "A bunker, walking on arms and legs of stitched meat. Smaller arms dangle from its belly, twitching. Eyes shine behind the gun slit. It sees you."
	icon = 'modular_ww2/icons/blockhouse/blockhouse.dmi'
	icon_state = "blockhouse"
	icon_living = "blockhouse"
	icon_dead = "blockhouse_dead"
	pixel_x = -48 // the sprite is four tiles long
	gender = NEUTER
	mob_biotypes = MOB_ORGANIC|MOB_ROBOTIC
	robust_searching = 1
	turns_per_move = 3
	move_to_delay = 3
	STACON = 20
	STASTR = 20
	STAWIL = 20
	STASPD = 13
	maxHealth = 3500 // the void dragon has 5000
	health = 3500
	harm_intent_damage = 50
	melee_damage_lower = 50 // same as a dragon
	melee_damage_upper = 70
	obj_damage = 150
	vision_range = 9
	aggro_vision_range = 12
	see_in_dark = 9
	retreat_distance = 0
	minimum_distance = 0
	limb_destroyer = TRUE
	base_intents = list(/datum/intent/simple/bite/dragon_bite/pillbox)
	attack_verb_continuous = "mauls"
	attack_verb_simple = "maul"
	attack_sound = list('sound/combat/hits/blunt/genblunt (1).ogg', 'sound/combat/hits/blunt/genblunt (2).ogg', 'sound/combat/hits/blunt/genblunt (3).ogg', 'sound/combat/hits/blunt/flailhit.ogg')
	d_intent = INTENT_PARRY
	defprob = 40
	speak_emote = list("groans")
	faction = list("undead") // leaves the machines and the dead alone
	footstep_type = null // it has louder ones of its own, see Moved()
	deathmessage = "buckles, and the bunker on its back crashes to the ground."
	del_on_death = FALSE
	can_have_ai = FALSE // the ai_controller does the thinking
	AIStatus = AI_OFF
	ai_controller = /datum/ai_controller/pillbox
	/// It has noticed someone.
	var/awake = FALSE
	/// Every second step is heard.
	var/steps_taken = 0
	/// world.time of the next chance to fire a shell.
	var/next_shell = 0
	/// world.time of the next foghorn.
	var/next_horn = 0
	/// world.time of the next barrage.
	var/next_barrage = 0

/mob/living/simple_animal/hostile/rogue/pillbox/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BLOODLOSS_IMMUNE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BASHDOORS, TRAIT_GENERIC)

/mob/living/simple_animal/hostile/rogue/pillbox/get_sound(input)
	switch(input)
		if("pain")
			return pick('sound/vo/mobs/troll/pain1.ogg', 'sound/vo/mobs/troll/pain2.ogg')
		if("death")
			return 'sound/vo/mobs/troll/death.ogg'

/mob/living/simple_animal/hostile/rogue/pillbox/apply_damage(damage = 0, damagetype = BRUTE, def_zone = null, blocked = FALSE, forced = FALSE, spread_damage = FALSE)
	. = ..()
	if(. && stat != DEAD && damage > 10 && prob(20))
		emote("pain")

/// Goes after whoever shoots it from out of sight. It does not use ai_retaliate, which makes a mob
/// forget its target and wander off whenever one of its checks on the attacker fails.
/mob/living/simple_animal/hostile/rogue/pillbox/bullet_act(obj/projectile/P, def_zone)
	var/mob/living/shooter = P.firer
	. = ..()
	if(stat != CONSCIOUS || !ai_controller || !istype(shooter) || QDELETED(shooter))
		return
	var/atom/current_prey = ai_controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!QDELETED(current_prey))
		return
	var/datum/targetting_datum/judgement = ai_controller.blackboard[BB_TARGETTING_DATUM]
	if(judgement?.can_attack(src, shooter))
		ai_controller.set_blackboard_key(BB_BASIC_MOB_CURRENT_TARGET, shooter)

/mob/living/simple_animal/hostile/rogue/pillbox/Aggro()
	. = ..()
	notice_prey()

/// Reach and speed of a dragon's bite, with claws.
/datum/intent/simple/bite/dragon_bite/pillbox
	name = "maul"
	attack_verb = list("mauls", "crushes", "tears into")

/mob/living/simple_animal/hostile/rogue/pillbox/Moved(atom/OldLoc, Dir)
	. = ..()
	if(stat != CONSCIOUS || !isopenturf(loc) || throwing)
		return
	steps_taken++
	if(steps_taken % 2)
		playsound(src, pick('modular_ww2/sound/blockhouse/stomp1.ogg', 'modular_ww2/sound/blockhouse/stomp2.ogg', 'modular_ww2/sound/blockhouse/stomp3.ogg', 'modular_ww2/sound/blockhouse/stomp4.ogg'), 100, FALSE, PILLBOX_STOMP_RANGE - SOUND_RANGE)

// ---------- The foghorn

/// Called whenever it has a target. Only the first time matters.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/notice_prey()
	if(awake || stat == DEAD)
		return
	awake = TRUE
	next_shell = world.time + PILLBOX_SHELL_INTERVAL
	next_barrage = world.time + PILLBOX_BARRAGE_FIRST
	sound_horn()

/mob/living/simple_animal/hostile/rogue/pillbox/proc/sound_horn()
	next_horn = world.time + PILLBOX_HORN_INTERVAL
	var/turf/source_turf = get_turf(src)
	if(!source_turf)
		return
	visible_message(span_userdanger("[src] sounds its horn!"))
	var/pitch = 48000 * rand(100 - PILLBOX_HORN_VARIATION, 100 + PILLBOX_HORN_VARIATION) / 100 // 48000 Hz is the file's own speed. The same for everyone
	for(var/mob/listener as anything in GLOB.player_list)
		var/turf/listener_turf = get_turf(listener)
		if(listener_turf?.z != source_turf.z)
			continue
		var/distance = get_dist(listener_turf, source_turf)
		if(distance > PILLBOX_HORN_RANGE * 3)
			continue
		if(distance > PILLBOX_HORN_RANGE)
			listener.playsound_local(null, 'modular_ww2/sound/blockhouse/foghorn.ogg', 30, FALSE, pitch)
			continue
		listener.playsound_local(null, 'modular_ww2/sound/blockhouse/foghorn.ogg', 100, FALSE, pitch) // no source, so distance does not soften it
		shake_camera(listener, 1.5 SECONDS, 3)

// ---------- The artillery shell

/// Called all the time while it has a target. Sounds the horn, calls a barrage or fires a shell when each is due.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/consider_shelling(atom/victim)
	if(stat != CONSCIOUS)
		return
	if(world.time >= next_horn)
		sound_horn()
	if(world.time >= next_barrage)
		start_barrage(victim)
		return
	if(world.time < next_shell)
		return
	next_shell = world.time + PILLBOX_SHELL_INTERVAL
	if(prob(PILLBOX_SHELL_CHANCE))
		fire_shell(victim)

/mob/living/simple_animal/hostile/rogue/pillbox/proc/fire_shell(atom/victim)
	var/turf/aimed_at = get_turf(victim)
	if(!aimed_at || aimed_at.z != z)
		return
	face_atom(aimed_at)
	visible_message(span_userdanger("[src] fires a shell into the air!"))
	playsound(src, 'modular/timesoldier/sounds/wepons/cannon.ogg', 100, TRUE)
	show_gun_blast(aimed_at, 4)
	ww2_distant_report(src, WW2_SOUND_DISTANT_HEAVY, 60)
	new /obj/effect/pillbox_shell(pick(get_landings(aimed_at, PILLBOX_SHELL_SCATTER)), src)

/// Every open tile around the target. Never empty.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/get_landings(turf/aimed_at, scatter)
	var/list/landings = list()
	for(var/turf/candidate as anything in RANGE_TURFS(scatter, aimed_at))
		if(!candidate.density)
			landings += candidate
	return length(landings) ? landings : list(aimed_at)

// ---------- The barrage, after the mortar events of IS12-Warfare

/// Freezes in place, announces it to everyone around, and lets distant guns be heard before the shells come.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/start_barrage(atom/victim)
	var/turf/source_turf = get_turf(src)
	var/turf/victim_turf = get_turf(victim)
	if(!source_turf || victim_turf?.z != source_turf.z)
		return
	next_barrage = world.time + PILLBOX_BARRAGE_INTERVAL
	next_shell = world.time + PILLBOX_BARRAGE_WARNING + PILLBOX_SHELL_FLIGHT + PILLBOX_SHELL_INTERVAL
	ai_controller?.PauseAi(PILLBOX_BARRAGE_WARNING + PILLBOX_SHELL_FLIGHT + 5)
	visible_message(span_userdanger("[src] digs its hands into the ground and goes still!"))
	for(var/mob/listener as anything in GLOB.player_list)
		var/turf/listener_turf = get_turf(listener)
		if(listener_turf?.z == source_turf.z && get_dist(listener_turf, source_turf) <= PILLBOX_BARRAGE_NOTICE)
			to_chat(listener, "<font size=5 color='#c0392b'><b>INCOMING INTO NO-MAN'S LAND!!</b></font>")
	rumble()
	addtimer(CALLBACK(src, PROC_REF(rumble)), 1 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(rumble)), 2 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(drop_barrage), WEAKREF(victim), victim_turf), PILLBOX_BARRAGE_WARNING)

/// Guns firing somewhere far away.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/rumble()
	var/turf/source_turf = get_turf(src)
	if(stat != CONSCIOUS || !source_turf)
		return
	for(var/mob/listener as anything in GLOB.player_list)
		var/turf/listener_turf = get_turf(listener)
		if(listener_turf?.z == source_turf.z && get_dist(listener_turf, source_turf) <= PILLBOX_BARRAGE_NOTICE)
			listener.playsound_local(null, 'modular_ww2/sound/blockhouse/barrage_distant.ogg', 70, TRUE)

/// Killing it during the warning calls the barrage off.
/mob/living/simple_animal/hostile/rogue/pillbox/proc/drop_barrage(datum/weakref/victim_ref, turf/last_seen)
	if(stat != CONSCIOUS)
		return
	var/atom/victim = victim_ref?.resolve()
	var/turf/aimed_at = get_turf(victim) || last_seen
	if(!aimed_at)
		return
	if(aimed_at.z != z)
		aimed_at = last_seen
	var/list/landings = get_landings(aimed_at, PILLBOX_BARRAGE_SCATTER)
	for(var/i in 1 to PILLBOX_BARRAGE_SHELLS)
		if(!length(landings))
			break
		new /obj/effect/pillbox_shell/barrage(pick_n_take(landings), src)

/// The shadow of the shell on the ground. It grows until the shell arrives.
/obj/effect/pillbox_shell
	name = "shadow of a falling shell"
	desc = "RUN!"
	icon = 'modular_ww2/icons/blockhouse/shell_shadow.dmi'
	icon_state = "shadow"
	pixel_x = -32
	pixel_y = -32
	anchored = TRUE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	layer = BELOW_MOB_LAYER
	alpha = 60
	/// Whatever fired it is not hurt by it.
	var/datum/weakref/shooter
	var/whistle_volume = 100
	/// How far shrapnel flies. At 0 there is none.
	var/shrapnel_radius = 0

/// Eight of these fall at once, so each whistles more quietly.
/obj/effect/pillbox_shell/barrage
	whistle_volume = 50
	shrapnel_radius = PILLBOX_BARRAGE_SHRAPNEL

/obj/effect/pillbox_shell/Initialize(mapload, mob/living/fired_by)
	. = ..()
	shooter = WEAKREF(fired_by)
	var/matrix/small = matrix()
	small.Scale(0.3)
	transform = small
	animate(src, transform = matrix(), alpha = 210, time = PILLBOX_SHELL_FLIGHT)
	playsound(src, 'modular_ww2/sound/blockhouse/shell_incoming.ogg', whistle_volume, FALSE) // as long as the flight
	addtimer(CALLBACK(src, PROC_REF(come_into_view)), PILLBOX_SHELL_FLIGHT - 3)
	addtimer(CALLBACK(src, PROC_REF(impact)), PILLBOX_SHELL_FLIGHT)

/// The last moment, when the shell itself can be seen coming down.
/obj/effect/pillbox_shell/proc/come_into_view()
	new /obj/effect/temp_visual/pillbox_shell_drop(get_turf(src))

/obj/effect/temp_visual/pillbox_shell_drop
	name = "artillery shell"
	icon = 'modular_ww2/icons/blockhouse/shell.dmi'
	icon_state = "shell"
	layer = FLY_LAYER
	plane = GAME_PLANE_UPPER
	randomdir = FALSE
	duration = 3
	pixel_z = 300

/obj/effect/temp_visual/pillbox_shell_drop/Initialize(mapload)
	. = ..()
	animate(src, pixel_z = 0, time = duration)

/obj/effect/pillbox_shell/proc/impact()
	var/turf/epicenter = get_turf(src)
	if(!epicenter)
		qdel(src)
		return
	var/mob/living/gunner = shooter?.resolve()
	// The explosion is for show and for furniture. The blast below does the real damage.
	explosion(epicenter, light_impact_range = 1, flash_range = 0, soundin = pick(PILLBOX_SHELL_SOUNDS), cause = src, culprit = gunner)
	for(var/mob/living/victim in range(1, epicenter))
		if(victim != gunner && victim.stat != DEAD)
			blast(victim, gunner)
	if(shrapnel_radius)
		ww2_throw_shrapnel(src, shrapnel_radius, gunner, /obj/projectile/bullet/modern/pellet/shrapnel/pillbox)
	for(var/mob/living/onlooker in range(7, epicenter))
		shake_camera(onlooker, 5, 3)
	qdel(src)

/// Flies past the PILLBOX that called it down, unlike a grenade's.
/obj/projectile/bullet/modern/pellet/shrapnel/pillbox
	name = "shell fragment"
	ignore_source_check = FALSE

/obj/effect/pillbox_shell/proc/blast(mob/living/victim, mob/living/gunner)
	log_combat(gunner || src, victim, "shelled", src)
	if(!ishuman(victim))
		victim.apply_damage(200, BRUTE)
		return
	var/mob/living/carbon/human/person = victim
	if(person.status_flags & GODMODE)
		return
	to_chat(person, span_userdanger("The shell bursts right beside me!"))
	person.damage_clothes(300, BRUTE, "blunt")
	person.Knockdown(2 SECONDS)
	person.take_gun_noise(WW2_TINNITUS_START)
	var/obj/item/bodypart/chest = person.get_bodypart(BODY_ZONE_CHEST)
	chest?.update_HP() // the chest's health follows Constitution, but only once it has been checked
	chest?.receive_damage(50, chest.max_damage * PILLBOX_SHELL_BURN)
	for(var/i in 1 to PILLBOX_SHELL_FRAGMENTS)
		if(QDELETED(person))
			return
		var/obj/projectile/bullet/modern/pellet/shrapnel/fragment = new(get_turf(person))
		fragment.name = "shell fragment"
		fragment.firer = gunner
		person.bullet_act(fragment, pick(BODY_ZONE_CHEST, BODY_ZONE_L_ARM, BODY_ZONE_R_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_LEG))
		if(!QDELETED(fragment))
			qdel(fragment)

// ---------- What it leaves behind

/// Five different guns out of the most expensive ones, each with enough ammunition for two full loads or close to it.
/mob/living/simple_animal/hostile/rogue/pillbox/drop_loot()
	. = ..()
	var/list/armory = list(
		/obj/item/gun/ballistic/modern/action/rifle/lewis = list(/obj/item/ammo_box/magazine/modern/lewis = 2),
		/obj/item/gun/ballistic/modern/action/rifle/dp47 = list(/obj/item/ammo_box/magazine/modern/dp47 = 2),
		/obj/item/gun/ballistic/modern/action/rifle/patience = list(/obj/item/ammo_box/modern/carton/amr = 2),
		/obj/item/gun/ballistic/modern/action/rifle/reaper = list(/obj/item/ammo_box/modern/clip/reaper = 2),
		/obj/item/gun/ballistic/modern/action/rifle/mondragon = list(/obj/item/ammo_box/modern/clip/mondragon = 2),
		/obj/item/gun/ballistic/modern/action/rifle/rattlesnake = list(/obj/item/ammo_box/modern/handful/rattlesnake = 2),
		/obj/item/gun/ballistic/modern/action/pistol/mpcolt = list(/obj/item/ammo_box/magazine/modern/cfmag = 2),
		/obj/item/gun/ballistic/modern/action/pistol/commandant = list(/obj/item/ammo_box/modern/clip/pistol = 4), // it takes two clips to fill
		/obj/item/gun/ballistic/modern/action/pistol/risvocarb = list(/obj/item/ammo_box/modern/clip/pistol = 6), // it takes three
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(/obj/item/ammo_box/modern/handful/shotgun = 1, /obj/item/ammo_box/modern/handful/shotgun/buckshot = 1),
		/obj/item/gun/ballistic/modern/action/shotgun/auto8 = list(/obj/item/ammo_box/modern/handful/shotgun = 1, /obj/item/ammo_box/modern/handful/shotgun/buckshot = 1),
		/obj/item/gun/ballistic/modern/action/shotgun/auto5 = list(/obj/item/ammo_box/modern/handful/shotgun = 1, /obj/item/ammo_box/modern/handful/shotgun/buckshot = 1),
	)
	var/turf/center = get_turf(src)
	if(!center)
		return
	var/list/spots = list(center)
	for(var/turf/nearby as anything in RANGE_TURFS(1, center))
		if(!nearby.density)
			spots |= nearby
	for(var/i in 1 to 5)
		var/gun_type = pick(armory)
		var/list/ammunition = armory[gun_type]
		armory -= gun_type
		var/turf/spot = pick(spots)
		if(length(spots) > 1)
			spots -= spot // each gun gets its own pile
		new gun_type(spot)
		for(var/ammo_type in ammunition)
			for(var/count in 1 to ammunition[ammo_type])
				new ammo_type(spot)

// ---------- How it thinks

/datum/ai_controller/pillbox
	movement_delay = 0.4 SECONDS // a dragon takes 0.3
	ai_movement = /datum/ai_movement/pillbox
	blackboard = list(
		BB_TARGETTING_DATUM = new /datum/targetting_datum/basic()
	)
	planning_subtrees = list(
		/datum/ai_planning_subtree/simple_find_target/closest,
		/datum/ai_planning_subtree/pillbox_artillery,
		/datum/ai_planning_subtree/attack_obstacle_in_path,
		/datum/ai_planning_subtree/basic_melee_attack_subtree,
	)
	idle_behavior = /datum/idle_behavior/idle_random_walk/pillbox

/// Only wanders when it has nobody to hunt. It never retreats.
/datum/idle_behavior/idle_random_walk/pillbox/perform_idle_behavior(delta_time, datum/ai_controller/controller)
	var/atom/prey = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!QDELETED(prey))
		return
	return ..()

/// Sounds the horn at the first target, and gives the gun its chance. Never holds up the melee.
/datum/ai_planning_subtree/pillbox_artillery/SelectBehaviors(datum/ai_controller/controller, delta_time)
	. = ..()
	var/mob/living/simple_animal/hostile/rogue/pillbox/beast = controller.pawn
	var/atom/victim = controller.blackboard[BB_BASIC_MOB_CURRENT_TARGET]
	if(!istype(beast) || QDELETED(victim))
		return
	beast.notice_prey()
	INVOKE_ASYNC(beast, TYPE_PROC_REF(/mob/living/simple_animal/hostile/rogue/pillbox, consider_shelling), victim)

/**
 * Walks straight at its target, and only plans a route when something is in the way.
 * The usual hybrid_pathing follows routes to where the target used to be, which makes a beast this long pace back and forth.
 */
/datum/ai_movement/pillbox
	max_pathing_attempts = 12

/datum/ai_movement/pillbox/process(delta_time)
	for(var/datum/ai_controller/controller as anything in moving_controllers)
		if(QDELETED(controller) || QDELETED(controller.pawn) || QDELETED(controller.current_movement_target))
			continue
		if(!COOLDOWN_FINISHED(controller, movement_cooldown))
			continue
		COOLDOWN_START(controller, movement_cooldown, controller.movement_delay)
		if(!controller.can_move() || world.time < controller.paused_until) // it stands still during a barrage
			continue
		var/mob/living/walker = controller.pawn
		walker.set_glide_size(DELAY_TO_GLIDE_SIZE(controller.movement_delay)) // so each step flows into the next
		advance(controller)

/datum/ai_movement/pillbox/proc/advance(datum/ai_controller/controller)
	var/mob/living/walker = controller.pawn
	var/turf/here = get_turf(walker)
	var/turf/goal = get_turf(controller.current_movement_target)
	if(!here || here.z != goal?.z)
		return
	if(get_dist(here, goal) <= 1)
		controller.movement_path = null
		return
	// A route that no longer leads to the target is worse than none.
	if(length(controller.movement_path))
		var/turf/route_end = controller.movement_path[length(controller.movement_path)]
		if(get_dist(route_end, goal) > 2)
			controller.movement_path = null
	if(!length(controller.movement_path))
		if(step_straight(walker, here, goal))
			controller.pathing_attempts = 0
			return
		if(!COOLDOWN_FINISHED(controller, repath_cooldown))
			return
		COOLDOWN_START(controller, repath_cooldown, 1 SECONDS)
		controller.pathing_attempts++
		if(controller.pathing_attempts >= max_pathing_attempts)
			controller.CancelActions()
			return
		controller.movement_path = get_path_to(walker, controller.current_movement_target, TYPE_PROC_REF(/turf, Heuristic_cardinal_3d), max_path_distance + 1, 250, 1, id = controller.get_access(), allow_multiz = FALSE)
		if(QDELETED(walker))
			return
		here = get_turf(walker)
	while(length(controller.movement_path) && controller.movement_path[1] == here)
		controller.movement_path.Cut(1, 2)
	if(!length(controller.movement_path))
		return
	var/turf/next_step = controller.movement_path[1]
	if(next_step.z == here.z && get_dist(here, next_step) == 1)
		walker.Move(next_step, get_dir(here, next_step))
	if(get_turf(walker) == next_step)
		controller.movement_path.Cut(1, 2)
	else
		controller.movement_path = null // pushed off the route, or something moved into it

/// Keeps going the way it faces until it is level with the target, then turns. Turning at every step would make it swing around like a weathervane.
/datum/ai_movement/pillbox/proc/step_straight(mob/living/walker, turf/here, turf/goal)
	var/distance_x = goal.x - here.x
	var/distance_y = goal.y - here.y
	var/sideways = distance_x ? (distance_x > 0 ? EAST : WEST) : 0
	var/lengthwise = distance_y ? (distance_y > 0 ? NORTH : SOUTH) : 0
	var/go_sideways = abs(distance_y) <= 1 || ((walker.dir & (EAST|WEST)) && abs(distance_x) > 1)
	var/list/headings = go_sideways ? list(sideways, lengthwise) : list(lengthwise, sideways)
	for(var/heading in headings)
		if(!heading)
			continue
		var/turf/next_step = get_step(here, heading)
		if(!next_step || is_type_in_typecache(next_step, GLOB.dangerous_turfs) || next_step.is_blocked_turf(exclude_mobs = TRUE, source_atom = walker))
			continue
		walker.Move(next_step, heading)
		if(get_turf(walker) != here)
			return TRUE
	return FALSE

#undef PILLBOX_SHELL_INTERVAL
#undef PILLBOX_SHELL_CHANCE
#undef PILLBOX_SHELL_FLIGHT
#undef PILLBOX_SHELL_SCATTER
#undef PILLBOX_SHELL_BURN
#undef PILLBOX_SHELL_FRAGMENTS
#undef PILLBOX_SHELL_SOUNDS
#undef PILLBOX_BARRAGE_FIRST
#undef PILLBOX_BARRAGE_INTERVAL
#undef PILLBOX_BARRAGE_WARNING
#undef PILLBOX_BARRAGE_SHELLS
#undef PILLBOX_BARRAGE_SCATTER
#undef PILLBOX_BARRAGE_SHRAPNEL
#undef PILLBOX_BARRAGE_NOTICE
#undef PILLBOX_HORN_INTERVAL
#undef PILLBOX_HORN_VARIATION
#undef PILLBOX_HORN_RANGE
#undef PILLBOX_STOMP_RANGE
