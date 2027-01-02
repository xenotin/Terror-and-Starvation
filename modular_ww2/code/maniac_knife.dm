// The Maniac's knife. It belongs to them alone: anyone else who gets hold of it drops it at once.
// It can steal a face like the profane dagger of Graggar's assassins (special.dm), but it takes no souls.
// Everyone sees a clean steel dagger. Only Maniacs see what it really looks like.

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac
	name = "Your Eternal Reward"
	desc = "A steel dagger with a blade that winds like a snake, clean enough to see a face in. The guard curls into two claws. It feels like something out of a dream."
	icon = 'modular_ww2/icons/maniac_knife.dmi'
	icon_state = "maniac_knife"
	possible_item_intents = list(/datum/intent/dagger/cut, /datum/intent/dagger/thrust, /datum/intent/peculate)
	force = 35
	sellprice = 0
	smeltresult = null
	resistance_flags = INDESTRUCTIBLE
	stealthy_audio = TRUE
	embedding = list("embed_chance" = 0) // stuck in a victim, they would carry it off
	/// Damage to people who are Marked for Death.
	var/marked_force = 45
	COOLDOWN_DECLARE(seek_cooldown)

/// Shown in place of the clean knife wherever it lies: on the ground, in a hand slot or in a bag. On somebody's body it always looks clean.
/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/Initialize(mapload)
	. = ..()
	var/image/true_form = image(icon, src, "maniac_knife_true")
	true_form.name = name
	true_form.override = TRUE
	add_alt_appearance(/datum/atom_hud/alternate_appearance/basic/maniac, "maniac_knife", true_form, NONE)

/// Only Maniacs see it. People who log in are checked by the parent, and ww2_update_maniac_sight() does it for those already playing.
/datum/atom_hud/alternate_appearance/basic/maniac/New(key, image/I, options = NONE)
	..()
	for(var/mob/viewer as anything in GLOB.player_list)
		if(mobShouldSee(viewer))
			add_hud_to(viewer)

/datum/atom_hud/alternate_appearance/basic/maniac/mobShouldSee(mob/M)
	return !!M.mind?.has_antag_datum(/datum/antagonist/maniac)

/// Called when somebody becomes a Maniac or stops being one.
/mob/proc/ww2_update_maniac_sight(sees_truth)
	for(var/datum/atom_hud/alternate_appearance/basic/maniac/truth in GLOB.active_alternate_appearances)
		if(!sees_truth)
			while(truth.hudusers[src]) // counted once more at every login
				truth.remove_hud_from(src)
		else if(!truth.hudusers[src])
			truth.add_hud_to(src)

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/proc/accepts_wielder(mob/user)
	return !!user.mind?.has_antag_datum(/datum/antagonist/maniac)

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/examine(mob/user)
	. = ..()
	if(accepts_wielder(user))
		. += span_danger("It is red, and it drips. Nobody else seems to see it. It is the only thing here that is real.")
		. += span_info("Use it in hand to feel for anyone Marked for Death. Peculate takes the face of the dead and the dying.")

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	if(ishuman(user) && !accepts_wielder(user))
		addtimer(CALLBACK(src, PROC_REF(reject), user), 0) // once it has settled in their hand

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/proc/reject(mob/living/carbon/human/user)
	if(QDELETED(user) || loc != user || accepts_wielder(user))
		return
	user.dropItemToGround(src, TRUE)
	if(!user.client || user.stat != CONSCIOUS) // creatures would do nothing else all day
		return
	user.emote("scream", forced = TRUE)
	user.say("This isn't my destiny.", forced = "the Maniac's knife")

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/pre_attack(mob/living/carbon/human/target, mob/living/user = usr, params)
	force = (istype(target) && HAS_TRAIT(target, TRAIT_ASSASSIN_TARGET)) ? marked_force : initial(force)
	update_force_dynamic() // the number that attacks really use
	return FALSE

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/attack_self(mob/user)
	. = ..()
	if(!ishuman(user) || !accepts_wielder(user))
		return
	if(!COOLDOWN_FINISHED(src, seek_cooldown))
		to_chat(user, span_warning("Too soon!"))
		return
	var/list/marked = list()
	for(var/mob/living/carbon/human/person in GLOB.human_list)
		if(person != user && person.stat != DEAD && person.z && HAS_TRAIT(person, TRAIT_ASSASSIN_TARGET))
			marked += person
	if(!length(marked))
		to_chat(user, span_warning("Nobody is marked."))
		return
	if(!do_after(user, 2 SECONDS, src))
		return
	var/mob/living/carbon/human/prey = input(user, "Choose a target.", "[name]") as null|anything in marked
	if(QDELETED(prey) || !prey.z || QDELETED(src) || !user.is_holding(src))
		return
	var/distance = get_dist(user, prey)
	var/nearness = distance <= 5 ? "very close" : (distance <= 15 ? "nearby" : "far away")
	var/level = prey.z > user.z ? ", somewhere above" : (prey.z < user.z ? ", somewhere below" : "")
	to_chat(user, span_danger("The blade pulls toward the [dir2text(get_dir(user, prey))]. [prey.real_name] feels [nearness][level]."))
	COOLDOWN_START(src, seek_cooldown, 2 MINUTES)

/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/afterattack(mob/living/carbon/human/target, mob/living/user = usr, proximity)
	. = ..()
	if(!proximity || !ishuman(target) || !ishuman(user) || target == user)
		return
	if(!istype(user.used_intent, /datum/intent/peculate) || !(target.stat == DEAD || target.health < target.crit_threshold))
		return
	steal_face(target, user)

/// Six seconds over somebody dead or dying, who needs a head.
/obj/item/rogueweapon/huntingknife/idagger/steel/maniac/proc/steal_face(mob/living/carbon/human/target, mob/living/carbon/human/user)
	if(!target.get_bodypart(BODY_ZONE_HEAD))
		to_chat(user, span_notice("There is no face left to take."))
		return
	var/datum/beam/drain = user.Beam(target, icon_state = "drain_life", time = 6 SECONDS)
	to_chat(user, span_danger("I start to take [target]'s face."))
	for(var/i in 1 to 2)
		playsound(user, get_sfx("changeling_absorb"), 100)
		if(!do_after(user, 3 SECONDS, target = target))
			qdel(drain)
			return
	qdel(drain)
	if(!user.client || !target.get_bodypart(BODY_ZONE_HEAD))
		return
	user.copy_physical_features(target)
	to_chat(user, span_purple("I take on a new face.."))
	ADD_TRAIT(target, TRAIT_DISFIGURED, TRAIT_GENERIC)
