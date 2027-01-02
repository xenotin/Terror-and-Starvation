// Splints mend broken arms and legs. Adapted from IS12-Warfare.
// A broken leg still carries its owner here, at a limp, and running on it can end in a fall.

/// How long a splint takes to put on or take off.
#define WW2_SPLINT_TIME (3 SECONDS)
/// How long it must stay on to mend the bone.
#define WW2_SPLINT_MEND_TIME (30 SECONDS)
/// Slowdown from each broken leg, and with a splint on it. A dislocated one is 2.
#define WW2_LIMP_SLOWDOWN 3
#define WW2_LIMP_SLOWDOWN_SPLINTED 1.5
/// Percent chance to fall with each tile run on a broken leg, and with a splint on it.
#define WW2_LIMP_FALL_CHANCE 12
#define WW2_LIMP_FALL_CHANCE_SPLINTED 6
#define MOVESPEED_ID_WW2_BROKEN_LEG "WW2_BROKEN_LEG"

/obj/item/ww2_splint
	name = "splint"
	desc = "Two straight sticks and a strip of cloth. It holds a broken arm or leg in place until the bone knits."
	icon = 'modular_ww2/icons/splint.dmi'
	icon_state = "splint"
	w_class = WEIGHT_CLASS_SMALL
	grid_width = 32
	grid_height = 32
	force = 0
	throwforce = 0
	/// Runs while it is mending a bone.
	var/mend_timer

/datum/crafting_recipe/roguetown/survival/ww2_splint
	name = "splint"
	result = /obj/item/ww2_splint
	reqs = list(
		/obj/item/grown/log/tree/stick = 2,
		/obj/item/natural/cloth = 1,
		)
	craftdiff = 0

/obj/item/ww2_splint/Destroy()
	stop_mending()
	return ..()

/obj/item/ww2_splint/get_mechanics_examine(mob/user)
	. = ..()
	. += span_notice("Aim at a broken arm or leg and use it there. The fracture mends after [DisplayTimeText(WW2_SPLINT_MEND_TIME)], if the splint stays on.")

/obj/item/ww2_splint/attack(mob/living/M, mob/living/user)
	if(!ishuman(M) || !M.can_inject(user, TRUE))
		return
	var/mob/living/carbon/human/patient = M
	var/obj/item/bodypart/limb = patient.get_bodypart(check_zone(user.zone_selected))
	if(!can_splint(limb, patient, user))
		return
	playsound(loc, 'sound/foley/bandage.ogg', 100, FALSE)
	if(patient == user)
		user.visible_message(span_notice("[user] starts to splint [user.p_their()] [limb.name]."), span_notice("I start to splint my [limb.name]."))
	else
		user.visible_message(span_notice("[user] starts to splint [patient]'s [limb.name]."), span_notice("I start to splint [patient]'s [limb.name]."))
	if(!move_after(user, WW2_SPLINT_TIME, target = patient) || QDELETED(src) || QDELETED(limb) || limb.owner != patient || !can_splint(limb, patient, user))
		return
	if(!user.dropItemToGround(src))
		return
	playsound(loc, 'sound/foley/bandage.ogg', 100, FALSE)
	limb.apply_splint(src)
	if(patient == user)
		user.visible_message(span_notice("[user] splints [user.p_their()] [limb.name]."), span_notice("I splint my [limb.name]."))
	else
		user.visible_message(span_notice("[user] splints [patient]'s [limb.name]."), span_notice("I splint [patient]'s [limb.name]."))

/// Tells the user why not.
/obj/item/ww2_splint/proc/can_splint(obj/item/bodypart/limb, mob/living/patient, mob/living/user)
	if(!limb?.is_splintable())
		to_chat(user, span_warning("A splint only fits an arm or a leg."))
		return FALSE
	if(limb.splint)
		to_chat(user, span_warning("There is already a splint."))
		return FALSE
	if(!limb.has_wound(/datum/wound/fracture))
		to_chat(user, span_warning("That bone isn't broken."))
		return FALSE
	if(patient == user && limb == user.get_bodypart(user.active_hand_index % 2 ? BODY_ZONE_L_ARM : BODY_ZONE_R_ARM))
		to_chat(user, span_warning("I can't splint the arm I'm using. I need my other hand for this."))
		return FALSE
	return TRUE

/// The "splinted" link in a health check. Clicking it takes the splint off.
/obj/item/ww2_splint/proc/get_link(obj/item/bodypart/limb, text)
	return "<a href='?src=[limb.owner ? REF(limb.owner) : REF(limb)];ww2_splinted_limb=[REF(limb)]' class='info'>[text][mend_timer ? " (mending)" : ""]</a>"

/obj/item/ww2_splint/proc/start_mending()
	stop_mending()
	mend_timer = addtimer(CALLBACK(src, PROC_REF(finish_mending)), WW2_SPLINT_MEND_TIME, TIMER_STOPPABLE)

/obj/item/ww2_splint/proc/stop_mending()
	if(!mend_timer)
		return
	deltimer(mend_timer)
	mend_timer = null

/obj/item/ww2_splint/proc/finish_mending()
	mend_timer = null
	var/obj/item/bodypart/limb = loc
	if(!istype(limb) || limb.splint != src || !limb.owner || limb.owner.stat == DEAD)
		return
	var/mended = FALSE
	for(var/datum/wound/fracture/bone in limb.wounds?.Copy())
		bone.remove_from_bodypart(force = TRUE)
		qdel(bone)
		mended = TRUE
	if(mended)
		to_chat(limb.owner, span_green("The bone in my [limb.name] has knit. I can take the splint off."))

// ---------- The limb

/obj/item/bodypart
	var/obj/item/ww2_splint/splint

/obj/item/bodypart/proc/is_splintable()
	return is_organic_limb() && (body_part & (LEG_LEFT | LEG_RIGHT | ARM_LEFT | ARM_RIGHT)) && body_zone != BODY_ZONE_CHEST && body_zone != BODY_ZONE_HEAD

/obj/item/bodypart/proc/apply_splint(obj/item/ww2_splint/new_splint)
	splint = new_splint
	new_splint.forceMove(src)
	new_splint.start_mending()
	splint_changed()

/// Takes the splint off and leaves it at the given place, or at the owner's feet. The bone stops mending.
/obj/item/bodypart/proc/remove_splint(atom/drop_to)
	if(!splint)
		return FALSE
	var/obj/item/ww2_splint/old_splint = splint
	splint = null
	old_splint.stop_mending()
	drop_to ||= owner?.drop_location() || drop_location()
	if(drop_to)
		old_splint.forceMove(drop_to)
	else
		qdel(old_splint)
	splint_changed()
	return TRUE

/obj/item/bodypart/proc/splint_changed()
	if(!owner)
		return
	update_disabled()
	owner.update_broken_legs()

/mob/living/carbon/human/Topic(href, href_list)
	if(!href_list["ww2_splinted_limb"])
		return ..()
	if(!usr.canUseTopic(src, BE_CLOSE, NO_DEXTERITY))
		return
	var/obj/item/bodypart/limb = locate(href_list["ww2_splinted_limb"]) in bodyparts
	var/obj/item/ww2_splint/old_splint = limb?.splint
	if(!old_splint)
		return
	if(usr == src)
		usr.visible_message(span_warning("[usr] starts to take the splint off [usr.p_their()] [limb.name]."), span_warning("I start to take the splint off my [limb.name]..."))
	else
		usr.visible_message(span_warning("[usr] starts to take the splint off [src]'s [limb.name]."), span_warning("I start to take the splint off [src]'s [limb.name]..."))
	if(!do_after(usr, WW2_SPLINT_TIME, needhand = TRUE, target = src) || QDELETED(limb) || limb.splint != old_splint)
		return
	limb.remove_splint()
	usr.put_in_hands(old_splint)

// ---------- The fracture

/// Whether this wound makes the limb useless.
/datum/wound/proc/disables_limb(obj/item/bodypart/limb)
	return disabling

/datum/wound/fracture/disables_limb(obj/item/bodypart/limb)
	if(limb.is_splintable() && (limb.splint || (limb.body_part & (LEG_LEFT | LEG_RIGHT))))
		return FALSE // splinted, or a leg that still carries us at a limp
	return ..()

/datum/wound/fracture/on_bodypart_gain(obj/item/bodypart/affected)
	if(affected.splint)
		var/obj/item/ww2_splint/broken_splint = affected.splint
		affected.splint = null
		qdel(broken_splint)
		affected.owner?.visible_message(span_warning("The splint on [affected.owner]'s [affected.name] snaps!"))
	. = ..()
	affected.owner?.update_broken_legs()

/datum/wound/fracture/on_bodypart_loss(obj/item/bodypart/affected)
	. = ..()
	affected.owner?.update_broken_legs()

// ---------- Limping

/mob/living/carbon
	/// Percent chance to fall with each tile we run, from broken legs.
	var/broken_leg_fall_chance = 0

/mob/living/carbon/proc/update_broken_legs()
	var/limp = 0
	broken_leg_fall_chance = 0
	for(var/obj/item/bodypart/limb as anything in bodyparts)
		if(!limb.is_splintable() || !(limb.body_part & (LEG_LEFT | LEG_RIGHT)) || !limb.has_wound(/datum/wound/fracture))
			continue
		limp += limb.splint ? WW2_LIMP_SLOWDOWN_SPLINTED : WW2_LIMP_SLOWDOWN
		broken_leg_fall_chance += limb.splint ? WW2_LIMP_FALL_CHANCE_SPLINTED : WW2_LIMP_FALL_CHANCE
	if(limp)
		add_movespeed_modifier(MOVESPEED_ID_WW2_BROKEN_LEG, update = TRUE, priority = 100, override = TRUE, multiplicative_slowdown = limp, movetypes = GROUND)
	else
		remove_movespeed_modifier(MOVESPEED_ID_WW2_BROKEN_LEG)

/mob/living/carbon/human/Move(NewLoc, direct)
	. = ..()
	if(!. || !broken_leg_fall_chance || m_intent != MOVE_INTENT_RUN || buckled || !(mobility_flags & MOBILITY_STAND) || get_leg_ignore())
		return
	if(!prob(broken_leg_fall_chance))
		return
	visible_message(span_danger("[src]'s broken leg gives way!"), span_userdanger("My broken leg gives way!"))
	emote("pain", forced = TRUE)
	Knockdown(2 SECONDS)

#undef WW2_SPLINT_TIME
#undef WW2_SPLINT_MEND_TIME
#undef WW2_LIMP_SLOWDOWN
#undef WW2_LIMP_SLOWDOWN_SPLINTED
#undef WW2_LIMP_FALL_CHANCE
#undef WW2_LIMP_FALL_CHANCE_SPLINTED
#undef MOVESPEED_ID_WW2_BROKEN_LEG
