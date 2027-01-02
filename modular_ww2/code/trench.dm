// Real trenches, dug by middle-clicking dirt or grass with a shovel. Look and idea from IS12-Warfare, recolored for this ground.
// Shots that crossed open ground fly over whoever stands in one, unless they were aimed at them.

/// How long a tile takes to dig, or to fill in again.
#define TRENCH_DIG_TIME (8 SECONDS)
#define TRENCH_DIG_STAMINA 20
/// How long a player takes to climb out.
#define TRENCH_CLIMB_TIME (1 SECONDS)
/// Percent chance that a shot aimed at somebody lying in a trench goes over them.
#define TRENCH_DUCK_CHANCE 75
/// How many pixels lower people stand.
#define TRENCH_DEPTH 8
/// As wide and high as the icon in trench_crop.dmi.
#define TRENCH_CROP_HEIGHT 32

/obj/structure/trench
	name = "trench"
	desc = "Dug by hand, and deep enough to stand in."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "trench_floor"
	plane = FLOOR_PLANE
	layer = ABOVE_OPEN_TURF_LAYER
	density = FALSE
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE|FIRE_PROOF|ACID_PROOF
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT // clicks go to the ground itself

/obj/structure/trench/Initialize(mapload)
	. = ..()
	dir = pick(GLOB.alldirs)
	update_trench_walls()
	update_neighbors(loc)
	for(var/mob/living/carbon/human/person in loc)
		person.enter_trench()

/obj/structure/trench/Destroy()
	var/turf/old_spot = loc
	. = ..()
	if(!isturf(old_spot))
		return
	update_neighbors(old_spot)
	for(var/mob/living/carbon/human/person in old_spot)
		person.leave_trench()

/obj/structure/trench/ex_act(severity, target, epicenter, devastation_range, heavy_impact_range, light_impact_range, flame_range)
	return

/obj/structure/trench/Crossed(atom/movable/AM)
	. = ..()
	if(ishuman(AM))
		var/mob/living/carbon/human/person = AM
		person.enter_trench()

/obj/structure/trench/Uncrossed(atom/movable/AM)
	. = ..()
	if(ishuman(AM))
		var/mob/living/carbon/human/person = AM
		if(!in_trench(person)) // not just a step further along it
			person.leave_trench()

/// Planks on every side that doesn't lead on into more trench.
/obj/structure/trench/proc/update_trench_walls()
	cut_overlays()
	for(var/direction in GLOB.cardinals)
		var/turf/beside = get_step(src, direction)
		if(!beside || (locate(/obj/structure/trench) in beside))
			continue
		var/mutable_appearance/wall = mutable_appearance(icon, "trench_wall_[dir2text(direction)]")
		switch(direction)
			if(NORTH)
				wall.pixel_y = 10
			if(SOUTH)
				wall.pixel_y = -16
			if(EAST)
				wall.pixel_x = 32
			if(WEST)
				wall.pixel_x = -32
		add_overlay(wall)

/obj/structure/trench/proc/update_neighbors(turf/center)
	if(!isturf(center))
		return
	for(var/direction in GLOB.cardinals)
		var/turf/beside = get_step(center, direction)
		var/obj/structure/trench/neighbor = beside ? (locate(/obj/structure/trench) in beside) : null
		if(!neighbor)
			continue
		neighbor.update_trench_walls()
		for(var/mob/living/carbon/human/person in beside)
			person.update_trench_crop()

/proc/in_trench(atom/thing)
	var/turf/spot = get_turf(thing)
	return spot ? !!(locate(/obj/structure/trench) in spot) : FALSE

// ---------- Digging

/obj/item/rogueweapon/shovel/examine(mob/user)
	. = ..()
	. += span_notice("Middle-click dirt or grass with it to dig a trench, and a trench to fill it in.")

/// Digs a trench, or fills in the one that is there.
/obj/item/rogueweapon/shovel/proc/dig_trench(mob/living/user, turf/open/floor/rogue/site)
	var/obj/item/rogueweapon/shovel/small/etool/folding = src
	if(istype(folding) && folding.folded)
		to_chat(user, span_warning("I have to unfold [src] first."))
		return
	var/obj/structure/trench/existing = locate() in site
	if(!can_dig_trench(user, site, existing))
		return
	if(existing)
		user.visible_message(span_notice("[user] starts filling in the trench."), span_notice("I start filling in the trench."))
	else
		user.visible_message(span_notice("[user] starts digging a trench."), span_notice("I start digging a trench."))
	for(var/i in 1 to 2)
		playsound(site, existing ? 'sound/items/empty_shovel.ogg' : 'sound/items/dig_shovel.ogg', 100, TRUE)
		if(!do_after(user, TRENCH_DIG_TIME / 2, target = site))
			return
	if(QDELETED(src) || (locate(/obj/structure/trench) in site) != existing || !can_dig_trench(user, site, existing))
		return
	user.stamina_add(TRENCH_DIG_STAMINA)
	if(existing)
		playsound(site, 'sound/items/empty_shovel.ogg', 100, TRUE)
		qdel(existing)
		user.visible_message(span_notice("[user] fills in the trench."), span_notice("I fill in the trench."))
		return
	playsound(site, 'sound/items/dig_shovel.ogg', 100, TRUE)
	if(!istype(site, /turf/open/floor/rogue/dirt/road))
		site.ChangeTurf(/turf/open/floor/rogue/dirt/road, flags = CHANGETURF_INHERIT_AIR)
	new /obj/structure/trench(site)
	user.visible_message(span_notice("[user] digs out a trench."), span_notice("I dig out a trench."))
	user.log_message("dug a trench at [AREACOORD(site)]", LOG_GAME)

/// Tells the user why not.
/obj/item/rogueweapon/shovel/proc/can_dig_trench(mob/living/user, turf/site, obj/structure/trench/existing)
	if(existing)
		for(var/mob/living/person in site)
			to_chat(user, span_warning("[person == user ? "I'm standing" : "[person] is"] in it."))
			return FALSE
	for(var/obj/structure/obstacle in site)
		if(obstacle == existing)
			continue
		if(obstacle.density || istype(obstacle, /obj/structure/closet/dirthole) || istype(obstacle, /obj/structure/spike_pit) || istype(obstacle, /obj/structure/irrigation_channel))
			to_chat(user, span_warning("[obstacle] is in the way."))
			return FALSE
	return TRUE

/// Middle click on ground that can be dug.
/turf/open/floor/rogue/proc/try_trench(mob/living/user)
	if(!isliving(user) || user.stat != CONSCIOUS)
		return
	var/obj/item/rogueweapon/shovel/shovel = user.get_active_held_item()
	if(!istype(shovel))
		shovel = user.get_inactive_held_item()
	if(istype(shovel))
		shovel.dig_trench(user, src)

/turf/open/floor/rogue/grass/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

/turf/open/floor/rogue/grassred/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

/turf/open/floor/rogue/grassyel/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

/turf/open/floor/rogue/grasscold/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

/turf/open/floor/rogue/grassgrey/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

/turf/open/floor/rogue/grasspurple/MiddleClick(mob/user, params)
	. = ..()
	try_trench(user)

// ---------- Standing in one

/mob/living/carbon/human
	var/standing_in_trench = FALSE
	/// The near edge of the trench hides our feet.
	var/trench_cropped = FALSE
	/// Busy climbing out.
	var/climbing_trench = FALSE
	/// Done climbing, and taking the step out.
	var/leaving_trench = FALSE

/mob/living/carbon/human/proc/enter_trench()
	if(!standing_in_trench)
		standing_in_trench = TRUE
		set_mob_offsets("trench", 0, -TRENCH_DEPTH)
	update_trench_crop()

/mob/living/carbon/human/proc/leave_trench()
	if(!standing_in_trench)
		return
	standing_in_trench = FALSE
	reset_offsets("trench")
	update_trench_crop()

/// Hides the feet behind the near edge, if there is one right in front of us.
/mob/living/carbon/human/proc/update_trench_crop()
	var/turf/below = get_step(src, SOUTH)
	var/should_crop = !!(standing_in_trench && !lying && below && !(locate(/obj/structure/trench) in below))
	if(should_crop == trench_cropped)
		return
	trench_cropped = should_crop
	if(!should_crop)
		remove_filter("trench")
		return
	add_filter("trench", 1, alpha_mask_filter(y = TRENCH_DEPTH - TRENCH_CROP_HEIGHT, icon = icon('modular_ww2/icons/trench_crop.dmi', "crop"), flags = MASK_INVERSE))

/mob/living/carbon/human/update_mobility()
	. = ..()
	if(standing_in_trench)
		update_trench_crop()

/// Players have to climb out. NPCs just walk, so that they don't get stuck.
/mob/living/carbon/human/Move(NewLoc, direct)
	if(!standing_in_trench || leaving_trench || !client || throwing || pulledby || buckled || (movement_type & (FLYING|FLOATING)))
		return ..()
	var/turf/destination = NewLoc
	if(!isturf(loc) || !istype(destination) || destination.density || in_trench(destination))
		return ..()
	if(!climbing_trench)
		INVOKE_ASYNC(src, PROC_REF(climb_out_of_trench), destination)
	return FALSE

/mob/living/carbon/human/proc/climb_out_of_trench(turf/destination)
	climbing_trench = TRUE
	if(do_after(src, HAS_TRAIT(src, TRAIT_FREERUNNING) ? TRENCH_CLIMB_TIME / 2 : TRENCH_CLIMB_TIME, needhand = FALSE, target = destination))
		leaving_trench = TRUE
		step(src, get_dir(src, destination))
		leaving_trench = FALSE
	climbing_trench = FALSE

// ---------- Cover

/obj/projectile/bullet
	/// It has flown over ground that isn't a trench, so it is too high to hit whoever stands in one by accident.
	var/crossed_open_ground = FALSE
	/// Fired by somebody lying in a trench, so it can't get out of it.
	var/fired_from_trench_floor = FALSE
	/// People lying in a trench that this shot was aimed at, and did not go over.
	var/list/trench_hits

/obj/projectile/bullet/fire(angle, atom/direct_target)
	if(in_trench(src))
		var/mob/living/shooter = firer
		fired_from_trench_floor = isliving(shooter) && shooter.lying && !unstoppable
	else
		crossed_open_ground = TRUE
	return ..()

/obj/projectile/bullet/Move(atom/newloc, dir = NONE)
	. = ..()
	if(!. || !fired || QDELETED(src) || crossed_open_ground || in_trench(src))
		return
	crossed_open_ground = TRUE
	if(fired_from_trench_floor)
		visible_message(span_warning("[src] buries itself in the side of the trench!"))
		qdel(src)

/// Grenade fragments go everywhere.
/obj/projectile/bullet/proc/trench_covers(mob/living/target)
	return crossed_open_ground && !unstoppable && in_trench(target) && get_dist(starting, target) > 1

/obj/projectile/bullet/modern/pellet/shrapnel/trench_covers(mob/living/target)
	return FALSE

/obj/projectile/bullet/can_hit_target(atom/target, list/passthrough, direct_target = FALSE, ignore_loc = FALSE)
	. = ..()
	if(!. || !isliving(target) || !trench_covers(target))
		return
	if(!direct_target)
		return FALSE
	var/mob/living/victim = target
	if(!victim.lying || (victim in trench_hits))
		return
	if(prob(TRENCH_DUCK_CHANCE))
		permutated |= victim // gone over, and not coming back
		return FALSE
	LAZYADD(trench_hits, victim)

#undef TRENCH_DIG_TIME
#undef TRENCH_DIG_STAMINA
#undef TRENCH_CLIMB_TIME
#undef TRENCH_DUCK_CHANCE
#undef TRENCH_DEPTH
#undef TRENCH_CROP_HEIGHT
