/// Lives ten seconds, stings, and forgets.
/mob/living/simple_animal/hostile/changeling_bee
	name = "bee"
	desc = "Buzzy buzzy bee, stingy sti- Ouch!"
	icon = 'modular_ww2/icons/changeling/bee.dmi'
	icon_state = "bee"
	icon_living = "bee"
	icon_dead = "bee"
	gender = FEMALE
	speak_emote = list("buzzes")
	health = 10
	maxHealth = 10
	melee_damage_lower = 1
	melee_damage_upper = 1
	attack_verb_continuous = "stings"
	attack_verb_simple = "sting"
	density = FALSE
	mob_size = MOB_SIZE_TINY
	mob_biotypes = MOB_ORGANIC
	movement_type = FLYING
	pass_flags = PASSTABLE|PASSGRILLE|PASSMOB
	environment_smash = ENVIRONMENT_SMASH_NONE
	obj_damage = 0
	move_to_delay = 2
	vision_range = 7
	aggro_vision_range = 7
	del_on_death = TRUE
	/// Injected with every sting.
	var/venom = /datum/reagent/toxin

/mob/living/simple_animal/hostile/changeling_bee/Initialize(mapload)
	. = ..()
	QDEL_IN(src, 10 SECONDS)

/mob/living/simple_animal/hostile/changeling_bee/AttackingTarget()
	. = ..()
	var/mob/living/victim = target
	if(isliving(victim) && victim.reagents && venom)
		victim.reagents.add_reagent(venom, rand(1, 5))

// ---------- Last Resort

/datum/action/changeling/headcrab
	name = "Last Resort"
	desc = "We sacrifice our current body in a moment of need, violently expanding to break through obstacles and reforming as a headslug. Costs 20 chemicals."
	helptext = "We will violently expand, destroying obstacles around us, then be placed in control of a small, fragile creature. We may attack a corpse like this to plant an egg which will slowly mature into a new form for us, taking the shape of its host."
	button_icon_state = "last_resort"
	category = "utility"
	chemical_cost = 20
	dna_cost = 1
	req_stat = DEAD
	ignores_fakedeath = TRUE
	disabled_by_fire = FALSE
	any_form = TRUE

/datum/action/changeling/headcrab/can_sting(mob/living/user, mob/living/victim)
	if(active || istype(user, /mob/living/simple_animal/hostile/changeling_headslug))
		return FALSE
	return ..()

/datum/action/changeling/headcrab/sting_action(mob/living/user, mob/living/victim)
	if(tgui_alert(user, "Are we sure we wish to destroy our body and create a headslug?", "Last Resort", list("Yes", "No")) != "Yes")
		return FALSE
	if(active || QDELETED(src) || QDELETED(user) || user != owner)
		return FALSE
	active = TRUE
	user.visible_message(span_boldwarning("[user]'s body begins to pulsate and swell unnaturally!"))
	playsound(user, 'modular_ww2/sound/changeling/crack1.ogg', 100, TRUE)
	animate(user, transform = user.transform * 1.5, color = "#ff0000", time = 1 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(burst), user), 1.1 SECONDS)
	return TRUE

/datum/action/changeling/headcrab/proc/burst(mob/living/user)
	active = FALSE
	var/turf/center = get_turf(user)
	var/datum/mind/our_mind = user?.mind
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(QDELETED(user) || !center || !our_mind || changeling?.parasite_burned)
		return
	if(is_walled(center))
		break_out(center, user)
	user.visible_message(span_boldwarning("[user]'s body ruptures in a violent explosion of biomass!"))
	playsound(center, 'modular_ww2/sound/changeling/goresplat.ogg', 100, TRUE)
	for(var/turf/open/bloody in view(4, center))
		if(prob(60))
			new /obj/effect/decal/cleanable/blood/splatter(bloody)
	for(var/mob/living/splattered in view(4, center))
		if(splattered == user || IS_CHANGELING(splattered))
			continue
		splattered.visible_message(span_danger("[splattered] is splattered with blood!"), span_userdanger("I am blinded by a shower of blood!"))
		if(get_dist(splattered, center) <= 2)
			splattered.adjustBruteLoss(15)
		splattered.Stun(4 SECONDS)
		splattered.blur_eyes(20)
		splattered.confused += 6

	changeling.save_stats(user)
	var/obj/shapeshift_holder/shape_holder = locate() in user
	if(shape_holder) // the body we were hiding goes with us
		shape_holder.restore()
		user = our_mind.current
	var/mob/living/simple_animal/hostile/changeling_headslug/slug = new(center)
	our_mind.transfer_to(slug, TRUE)
	to_chat(slug, span_warning("We burst out of the remains of our former body in a shower of gore!"))
	to_chat(slug, span_changeling("Attack a human corpse to plant our egg. Click a closed door to squeeze under it."))
	user.gib()

/datum/action/changeling/headcrab/proc/is_walled(turf/center)
	var/blocked = 0
	for(var/direction in GLOB.cardinals)
		var/turf/neighbor = get_step(center, direction)
		if(!neighbor || neighbor.density)
			blocked++
			continue
		for(var/obj/thing in neighbor)
			if(thing.density && thing.anchored)
				blocked++
				break
	return blocked >= 3

/// Ordinary walls and furniture next to us give way. Indestructible ones do not.
/datum/action/changeling/headcrab/proc/break_out(turf/center, mob/living/user)
	user.visible_message(span_boldwarning("[user]'s expanding form crushes the surrounding obstacles!"))
	for(var/turf/nearby as anything in RANGE_TURFS(1, center))
		for(var/obj/thing in nearby)
			if(thing.density && thing.anchored && !(thing.resistance_flags & INDESTRUCTIBLE))
				thing.take_damage(300, BRUTE, "blunt")
		if(iswallturf(nearby))
			nearby.take_damage(1000, BRUTE, "blunt")

/datum/antagonist/changeling/proc/save_stats(mob/living/body)
	if(!iscarbon(body))
		return
	saved_stats = list()
	for(var/stat in list(STATKEY_STR, STATKEY_PER, STATKEY_INT, STATKEY_CON, STATKEY_WIL, STATKEY_SPD, STATKEY_LCK))
		saved_stats[stat] = body.get_stat(stat)

/datum/antagonist/changeling/proc/load_stats(mob/living/body)
	for(var/stat in saved_stats)
		body.change_stat(stat, saved_stats[stat] - body.get_stat(stat))

/mob/living/simple_animal/hostile/changeling_headslug
	name = "headslug"
	desc = "A small, slug-like creature with a large, gaping maw. It's covered in a thick, slimy mucus."
	icon = CHANGELING_ITEM_ICON
	icon_state = "headslug"
	icon_living = "headslug"
	icon_dead = "headslug_dead"
	gender = NEUTER
	health = 50
	maxHealth = 50
	melee_damage_lower = 5
	melee_damage_upper = 5
	attack_verb_continuous = "chomps"
	attack_verb_simple = "chomp"
	base_intents = list(/datum/intent/simple/bite)
	speak_emote = list("squeaks")
	density = FALSE
	ventcrawler = VENTCRAWLER_ALWAYS
	pass_flags = PASSTABLE|PASSMOB
	mob_size = MOB_SIZE_SMALL
	mob_biotypes = MOB_ORGANIC
	environment_smash = ENVIRONMENT_SMASH_NONE
	obj_damage = 0
	AIStatus = AI_OFF
	can_have_ai = FALSE
	var/egg_lain = FALSE
	var/busy = FALSE

/mob/living/simple_animal/hostile/changeling_headslug/examine(mob/user)
	. = ..()
	if(stat != DEAD)
		. += client ? span_warning("It's moving around intelligently!") : span_notice("It appears to be moving around listlessly.")
	if(egg_lain)
		. += span_notice("Its reproductive equipment appears to have withered.")

/mob/living/simple_animal/hostile/changeling_headslug/AttackingTarget()
	var/obj/structure/mineral_door/door = target
	if(istype(door) && door.density)
		squeeze_under(door)
		return
	var/mob/living/carbon/human/host = target
	if(!egg_lain && ishuman(host) && host.stat == DEAD)
		plant_egg(host)
		return
	return ..()

/mob/living/simple_animal/hostile/changeling_headslug/proc/squeeze_under(obj/structure/mineral_door/door)
	set waitfor = FALSE
	if(busy)
		return
	busy = TRUE
	visible_message(span_warning("[src] begins to squeeze under [door]."), span_notice("We begin to squeeze under [door]."))
	if(do_after(src, 3 SECONDS, needhand = FALSE, target = door))
		forceMove(get_turf(door))
	busy = FALSE

/mob/living/simple_animal/hostile/changeling_headslug/proc/plant_egg(mob/living/carbon/human/host)
	if(HAS_TRAIT(host, TRAIT_HUSK) || host.is_shapeshift_shell())
		to_chat(src, span_warning("This body is ruined beyond usability."))
		return
	if(host.getorganslot(ORGAN_SLOT_CHANGELING_EGG))
		to_chat(src, span_warning("This body already carries an egg."))
		return
	egg_lain = TRUE
	var/obj/item/organ/changeling_egg/egg = new(host)
	egg.origin = mind
	egg.Insert(host)
	visible_message(span_warning("[src] plants something in [host]'s flesh!"), span_danger("We inject our egg into [host]'s body!"))
	to_chat(src, span_userdanger("With our egg laid, our death approaches rapidly... We must stay in this body to be born again, in about four minutes."))
	addtimer(CALLBACK(src, TYPE_PROC_REF(/mob/living, death)), 10 SECONDS)

/// Hatches four minutes after it is laid. Cutting it out in time stops it.
/obj/item/organ/changeling_egg
	name = "changeling egg"
	desc = "Twitching and disgusting."
	icon_state = "eggsac"
	zone = BODY_ZONE_CHEST
	slot = ORGAN_SLOT_CHANGELING_EGG
	var/datum/mind/origin
	var/time_left = 4 MINUTES
	var/hatch_timer
	var/hatches_at

/obj/item/organ/changeling_egg/Insert(mob/living/carbon/host, special = 0, drop_if_replaced = TRUE)
	. = ..()
	if(owner != host)
		return
	hatches_at = world.time + time_left
	hatch_timer = addtimer(CALLBACK(src, PROC_REF(hatch)), time_left, TIMER_STOPPABLE)

/obj/item/organ/changeling_egg/Remove(mob/living/carbon/host, special = FALSE, drop_if_replaced = TRUE)
	. = ..()
	if(hatch_timer)
		deltimer(hatch_timer)
		hatch_timer = null
		time_left = max(hatches_at - world.time, 1 SECONDS)

/obj/item/organ/changeling_egg/Destroy()
	if(hatch_timer)
		deltimer(hatch_timer)
		hatch_timer = null
	origin = null
	return ..()

/obj/item/organ/changeling_egg/proc/hatch()
	hatch_timer = null
	var/mob/living/carbon/human/host = owner
	var/turf/birthplace = get_turf(host)
	if(!ishuman(host) || !birthplace)
		return
	var/mob/living/old_body = origin?.current
	var/datum/antagonist/changeling/changeling = origin?.has_antag_datum(/datum/antagonist/changeling)
	// nobody is born if the player is alive somewhere else, or has left
	if(!changeling || (old_body && old_body.stat != DEAD) || !(old_body?.key || origin.get_ghost(TRUE)))
		host.visible_message(span_warning("Something in [host] twitches, and goes still."))
		Remove(host)
		qdel(src)
		return
	var/datum/changeling_profile/shape
	for(var/datum/changeling_profile/known as anything in changeling.stored_profiles)
		if(known.name == host.real_name)
			shape = known
			break
	if(!shape)
		shape = changeling.add_new_profile(host)
	var/mob/living/carbon/human/newborn = new(birthplace)
	origin.transfer_to(newborn, TRUE)
	shape.apply_body(newborn)
	changeling.current_profile = shape
	changeling.load_stats(newborn)
	changeling.give_power(/datum/action/changeling/lesserform)
	changeling.make_brain_decoy(newborn)
	newborn.visible_message(span_boldwarning("[host] bursts apart, and [newborn] climbs out!"), span_changelingbold("We are born again."))
	playsound(birthplace, 'modular_ww2/sound/changeling/goresplat.ogg', 100, TRUE)
	host.gib()

// ---------- Spread Infestation

/datum/action/changeling/spiders
	name = "Spread Infestation"
	desc = "Our form divides, creating a cluster of eggs which will grow into a Gorewidow, a swift and deadly arachnid. Costs 45 chemicals."
	helptext = "Gorewidows are ruthless creatures, as fast as a running man and hard to kill, and may attack their creators when fully grown. Requires at least 3 DNA absorptions."
	button_icon_state = "spread_infestation"
	category = "utility"
	chemical_cost = 45
	dna_cost = 1
	req_absorbs = 3

/datum/action/changeling/spiders/sting_action(mob/living/user, mob/living/victim)
	if(!isopenturf(user.loc))
		user.balloon_alert(user, "not enough space!")
		return FALSE
	new /obj/structure/changeling_spider_eggs(user.loc)
	return TRUE

/datum/ai_controller/spider/gorewidow
	movement_delay = 0.2 SECONDS // other spiders take 0.5

/// A skallax spider made of a changeling's flesh.
/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated/gorewidow
	name = "gorewidow"
	desc = "A spider the color of fresh blood, wet and glistening. Under the shell, its flesh looks almost human."
	icon = 'modular_ww2/icons/changeling/gorewidow.dmi'
	icon_state = "gorewidow"
	icon_living = "gorewidow"
	icon_dead = "gorewidow-dead"
	health = 500 // lives through five 7.62mmR rounds, at 90 damage each
	maxHealth = 500
	move_to_delay = 2
	speed = 0 // for when a ghost plays it
	ai_controller = /datum/ai_controller/spider/gorewidow

/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated/gorewidow/Life()
	production = 0 // no honey from this one
	return ..()

/obj/structure/changeling_spider_eggs
	name = "bloody egg cluster"
	desc = "A cluster of pulsing eggs, slick with blood. Something with too many legs moves inside."
	icon = CHANGELING_ITEM_ICON
	icon_state = "spider_eggs"
	anchored = TRUE
	density = FALSE
	max_integrity = 40

/obj/structure/changeling_spider_eggs/Initialize(mapload)
	. = ..()
	addtimer(CALLBACK(src, PROC_REF(hatch)), 90 SECONDS)

/obj/structure/changeling_spider_eggs/proc/hatch()
	var/list/candidates = pollGhostCandidates("Do you want to play as a Gorewidow, a changeling's spider?", null, null, 0, 15 SECONDS)
	if(QDELETED(src))
		return
	var/mob/living/simple_animal/hostile/retaliate/rogue/spider/mutated/gorewidow/spider = new(loc)
	spider.visible_message(span_danger("[spider] tears its way out of [src]!"))
	if(length(candidates))
		var/mob/dead/observer/picked = pick(candidates)
		spider.key = picked.key
		to_chat(spider, span_userdanger("I am a Gorewidow, born of a changeling's flesh. I owe nothing to anyone. I hunger."))
	qdel(src)
