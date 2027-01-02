// Digging in: an entrenching tool, earthworks, sandbags and barbed wire.
// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

// ---------- The tool

/// A small shovel that folds up. Any other shovel digs earthworks just as well, but takes up more room.
/obj/item/rogueweapon/shovel/small/etool
	name = "entrenching tool"
	desc = "A short folding spade. Arguably, a tool of war."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "etool"
	possible_item_intents = list(/datum/intent/shovelscoop, /datum/intent/mace/strike/shovel, /datum/intent/axe/chop, /datum/intent/irrigate)
	force = 20
	wdefense = 4
	max_blade_int = 50
	smeltresult = /obj/item/ingot/iron
	var/folded = FALSE

/obj/item/rogueweapon/shovel/small/etool/examine(mob/user)
	. = ..()
	. += span_notice("Use it in hand to [folded ? "unfold" : "fold"] it, or to tip the dirt on it out in front of me.")
	. += span_notice("To raise a brustwehr: SCOOP dirt, tip it out where I want the wall, then SCOOP four more loads onto that clod.")

/obj/item/rogueweapon/shovel/small/etool/update_icon()
	. = ..()
	if(folded && !heldclod)
		icon_state = "[initial(icon_state)]_fold"

/// Its sprite points the other way from the other shovels.
/obj/item/rogueweapon/shovel/small/etool/getonmobprop(tag)
	. = ..()
	if(tag == "gen")
		return list("shrink" = 0.6,"sx" = -1,"sy" = -5,"nx" = 6,"ny" = -2,"wx" = -4,"wy" = -4,"ex" = 5,"ey" = -5,"northabove" = 0,"southabove" = 1,"eastabove" = 1,"westabove" = 0,"nturn" = 94,"sturn" = 77,"wturn" = -70,"eturn" = 77,"nflip" = 0,"sflip" = 0,"wflip" = 8,"eflip" = 0)

/obj/item/rogueweapon/shovel/small/etool/attack_self(mob/living/user)
	if(heldclod)
		tip_out(user)
		return
	folded = !folded
	if(folded)
		possible_item_intents = list(/datum/intent/mace/strike/shovel)
		w_class = WEIGHT_CLASS_SMALL
		grid_height = 32
	else
		possible_item_intents = initial_intents()
		w_class = WEIGHT_CLASS_NORMAL
		grid_height = 64
	user.update_a_intents()
	update_icon()
	user.update_inv_hands()
	playsound(src, 'sound/items/empty_shovel.ogg', 40, TRUE)
	to_chat(user, span_notice("I [folded ? "fold" : "unfold"] [src]."))

/obj/item/rogueweapon/shovel/small/etool/proc/initial_intents()
	return list(/datum/intent/shovelscoop, /datum/intent/mace/strike/shovel, /datum/intent/axe/chop, /datum/intent/irrigate)

/// Dumping dirt on dug ground by clicking on it fills the hole, so this is how to start a wall there.
/obj/item/rogueweapon/shovel/small/etool/proc/tip_out(mob/living/user)
	var/turf/ahead = get_step(user, user.dir)
	if(!isopenturf(ahead) || istype(ahead, /turf/open/water))
		to_chat(user, span_warning("There's nowhere to tip it out."))
		return
	heldclod.forceMove(ahead)
	heldclod = null
	update_icon()
	user.update_inv_hands()
	playsound(ahead, 'sound/items/empty_shovel.ogg', 100, TRUE)

// ---------- The brustwehr: a breastwork of earth and planks. Takes five loads of dirt

/// A loaded shovel used on a loose clod starts one.
/obj/item/natural/dirtclod/attackby(obj/item/W, mob/user, params)
	var/obj/item/rogueweapon/shovel/shovel = W
	if(!istype(shovel) || !shovel.heldclod || user.used_intent?.type != /datum/intent/shovelscoop || !isturf(loc))
		return ..()
	start_brustwehr(shovel, user)

/obj/item/natural/dirtclod/proc/start_brustwehr(obj/item/rogueweapon/shovel/shovel, mob/user)
	var/turf/site = loc
	if(!can_raise_brustwehr(site, user))
		return
	to_chat(user, span_notice("I begin to raise a brustwehr."))
	playsound(site, 'sound/items/empty_shovel.ogg', 100, TRUE)
	if(!do_after(user, 2 SECONDS, target = src))
		return
	if(QDELETED(src) || loc != site || !shovel.heldclod || !can_raise_brustwehr(site, user))
		return
	QDEL_NULL(shovel.heldclod)
	shovel.update_icon()
	new /obj/structure/barricade/brustwehr_unfinished(site)
	qdel(src)

/proc/can_raise_brustwehr(turf/site, mob/user)
	if(!isopenturf(site) || istype(site, /turf/open/water))
		to_chat(user, span_warning("I can't raise a brustwehr here."))
		return FALSE
	for(var/obj/structure/obstacle in site)
		if(obstacle.density || istype(obstacle, /obj/structure/closet/dirthole) || istype(obstacle, /obj/structure/spike_pit) || istype(obstacle, /obj/structure/trench))
			to_chat(user, span_warning("There's no room, [obstacle] is in the way."))
			return FALSE
	return TRUE

/obj/structure/barricade/brustwehr_unfinished
	name = "unfinished brustwehr"
	desc = "A heap of earth, waiting for more."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "brustwehr_isntready"
	max_integrity = 10
	var/loads_needed = 3

/obj/structure/barricade/brustwehr_unfinished/examine(mob/user)
	. = ..()
	. += span_notice("It needs [loads_needed] more load\s of dirt. SCOOP some, then SCOOP it onto this.")

/obj/structure/barricade/brustwehr_unfinished/attackby(obj/item/W, mob/user, params)
	var/obj/item/rogueweapon/shovel/shovel = W
	if(!istype(shovel) || user.used_intent?.type != /datum/intent/shovelscoop)
		return ..()
	if(!shovel.heldclod)
		to_chat(user, span_warning("There's no dirt on [shovel]."))
		return
	playsound(src, 'sound/items/empty_shovel.ogg', 100, TRUE)
	if(!do_after(user, 1 SECONDS, target = src))
		return
	if(QDELETED(src) || !shovel.heldclod)
		return
	QDEL_NULL(shovel.heldclod)
	shovel.update_icon()
	loads_needed--
	if(loads_needed > 0)
		to_chat(user, span_notice("I heap dirt onto [src]. It needs [loads_needed] more load\s."))
		return
	user.visible_message(span_notice("[user] finishes a brustwehr."), span_notice("I finish the brustwehr."))
	new /obj/structure/barricade/brustwehr(loc)
	qdel(src)

/// Stops about half of the bullets that reach it, and none fired by somebody right behind it. Can be climbed, and walked along.
/obj/structure/barricade/brustwehr
	name = "brustwehr"
	desc = "A breastwork of packed earth and planks, to cover my ass."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "brustwehr_0"
	max_integrity = 4000
	climbable = TRUE

/obj/structure/barricade/brustwehr/Initialize(mapload)
	. = ..()
	update_icon()
	update_neighbors(loc)

/obj/structure/barricade/brustwehr/Destroy()
	var/turf/old_spot = loc
	. = ..()
	update_neighbors(old_spot)

/obj/structure/barricade/brustwehr/proc/update_neighbors(turf/center)
	if(!isturf(center))
		return
	for(var/direction in GLOB.cardinals)
		for(var/obj/structure/barricade/brustwehr/neighbor in get_step(center, direction))
			neighbor.update_icon()

/// The sprites are numbered by the sides that join another one.
/obj/structure/barricade/brustwehr/update_icon()
	. = ..()
	var/junction = 0
	for(var/direction in GLOB.cardinals)
		if(locate(/obj/structure/barricade/brustwehr) in get_step(src, direction))
			junction |= direction
	icon_state = "brustwehr_[junction]"

/obj/structure/barricade/brustwehr/examine(mob/user)
	. = ..()
	. += span_notice("An empty shovel can dig it away with SCOOP.")

/obj/structure/barricade/brustwehr/attackby(obj/item/W, mob/user, params)
	var/obj/item/rogueweapon/shovel/shovel = W
	if(!istype(shovel) || shovel.heldclod || user.used_intent?.type != /datum/intent/shovelscoop)
		return ..()
	user.visible_message(span_warning("[user] starts digging [src] away."), span_notice("I start digging [src] away."))
	playsound(src, 'sound/items/dig_shovel.ogg', 100, TRUE)
	if(!do_after(user, 8 SECONDS, target = src) || QDELETED(src) || shovel.heldclod)
		return
	playsound(src, 'sound/items/dig_shovel.ogg', 100, TRUE)
	shovel.heldclod = new /obj/item/natural/dirtclod(shovel)
	shovel.update_icon()
	qdel(src)

/obj/structure/barricade/brustwehr/CanPass(atom/movable/mover, turf/target)
	var/obj/projectile/shot = mover
	if(istype(shot) && shot.unstoppable) // nothing stops a .50
		return TRUE
	return ..()

/// Packed earth shrugs off small blasts. A direct hit from a big one blows it apart.
/obj/structure/barricade/brustwehr/ex_act(severity, target, epicenter, devastation_range, heavy_impact_range, light_impact_range, flame_range)
	if(QDELETED(src))
		return
	switch(severity)
		if(EXPLODE_DEVASTATE)
			blow_apart()
		if(EXPLODE_HEAVY)
			take_blast(rand(30, 60))
		if(EXPLODE_LIGHT)
			take_blast(rand(10, 30))

/obj/structure/barricade/brustwehr/proc/take_blast(percent)
	obj_integrity -= max_integrity * percent / 100
	if(obj_integrity <= 0)
		blow_apart()

/obj/structure/barricade/brustwehr/proc/blow_apart()
	visible_message(span_danger("[src] is blown apart!"))
	qdel(src)

// ---------- Sandbags: cover one side of a tile. Bullets are stopped coming in, not going out

/obj/item/sandbag
	name = "sandbags"
	desc = "A pile of sandbags. Set them up from the crafting menu: they go on my own tile, on the side I'm facing."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "sandbag_pile"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 32
	grid_height = 64

/obj/structure/fluff/railing/sandbag
	name = "sandbags"
	desc = "A stack of linen bags, filled with sand. I can't climb over it, but I can shoot out from behind it."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "sandbag"
	attacked_sound = 'sound/misc/hay_collect.ogg'
	destroy_sound = 'sound/misc/wood_saw.ogg'
	density = TRUE
	climbable = FALSE
	pass_crawl = FALSE
	max_integrity = 400

/obj/structure/fluff/railing/sandbag/CanPass(atom/movable/mover, turf/target)
	var/obj/projectile/shot = mover
	if(istype(shot) && shot.unstoppable) // nothing stops a .50
		return TRUE
	if(isobserver(mover))
		return TRUE
	return get_dir(loc, target) != dir

/obj/structure/fluff/railing/sandbag/examine(mob/user)
	. = ..()
	. += span_notice("I can take it down with an empty hand.")

/obj/structure/fluff/railing/sandbag/attack_hand(mob/user)
	. = ..()
	if(.)
		return
	user.visible_message(span_warning("[user] starts taking down [src]."), span_notice("I start taking down [src]."))
	if(!do_after(user, 8 SECONDS, target = src) || QDELETED(src))
		return
	playsound(src, 'modular_ww2/sound/trenches/softbuild.ogg', 100, TRUE)
	new /obj/item/sandbag(get_turf(user))
	qdel(src)

// ---------- Barbed wire: works like a spike pit, but lies on top of any ground

/obj/item/barbed_wire
	name = "barbed wire"
	desc = "A stack of barbed wire! Careful. Set it up from the crafting menu: it goes on the tile in front of me."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "barbwire_item"
	w_class = WEIGHT_CLASS_NORMAL
	grid_width = 64
	grid_height = 64

/obj/structure/spike_pit/barbed_wire
	name = "barbed wire"
	desc = "Don't touch this. Cut it with something sharp."
	icon = 'modular_ww2/icons/trenches.dmi'
	icon_state = "barbwire"
	max_integrity = 150

/obj/structure/spike_pit/barbed_wire/attackby(obj/item/I, mob/user, params)
	if(I.sharpness != IS_SHARP)
		if(istype(I, /obj/item/rogueweapon/shovel)) // a shovel covers up the pits, not this
			to_chat(user, span_warning("I need something sharp to cut [src]."))
			return
		return ..()
	user.visible_message(span_warning("[user] starts cutting through [src]."), span_notice("I start cutting through [src]."))
	playsound(src, 'modular_ww2/sound/trenches/barbedwire.ogg', 80, TRUE)
	if(!do_after(user, 4 SECONDS, target = src) || QDELETED(src))
		return
	playsound(src, 'modular_ww2/sound/trenches/barbedwire.ogg', 80, TRUE)
	qdel(src)

// ---------- Making them

/datum/crafting_recipe/roguetown/structure/sandbag
	name = "sandbags (uses 1)"
	result = /obj/structure/fluff/railing/sandbag
	reqs = list(/obj/item/sandbag = 1)
	ontile = TRUE
	buildsame = TRUE
	verbage_simple = "set up"
	verbage = "sets up"
	craftdiff = 0
	craftsound = 'modular_ww2/sound/trenches/softbuild.ogg'

/datum/crafting_recipe/roguetown/structure/barbed_wire
	name = "barbed wire (uses 1)"
	result = /obj/structure/spike_pit/barbed_wire
	reqs = list(/obj/item/barbed_wire = 1)
	verbage_simple = "set up"
	verbage = "sets up"
	craftdiff = 0
	craftsound = 'modular_ww2/sound/trenches/barbedwire.ogg'

/datum/crafting_recipe/roguetown/structure/barbed_wire/TurfCheck(mob/user, turf/T)
	if(locate(/obj/structure/spike_pit) in T)
		to_chat(user, span_warning("There's already something sharp here."))
		return FALSE
	return TRUE

/datum/anvil_recipe/tools/iron/etool
	name = "Entrenching Tool, Iron (+1 Stick)"
	additional_items = list(/obj/item/grown/log/tree/stick)
	created_item = /obj/item/rogueweapon/shovel/small/etool
	i_type = "Tools"
	display_category = ITEM_CAT_TOOLS_FIELD

/datum/supply_pack/rogue/ww2_fortifications
	group = "Fortifications"
	crate_name = "merchant guild's crate"
	crate_type = /obj/structure/closet/crate/chest/merchant
	not_in_public = TRUE

/datum/supply_pack/rogue/ww2_fortifications/etool
	name = "Entrenching Tool"
	cost = 20
	contains = list(/obj/item/rogueweapon/shovel/small/etool)

/datum/supply_pack/rogue/ww2_fortifications/sandbags
	name = "Sandbags (3)"
	cost = 10
	contains = list(/obj/item/sandbag, /obj/item/sandbag, /obj/item/sandbag)

/datum/supply_pack/rogue/ww2_fortifications/barbed_wire
	name = "Barbed Wire (3)"
	cost = 20
	contains = list(/obj/item/barbed_wire, /obj/item/barbed_wire, /obj/item/barbed_wire)
