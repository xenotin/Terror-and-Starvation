// Automatic weapons: hold the left button to aim, and they keep firing at the cursor from when the aim settles until it is let go.
// A quick click still fires a single shot. Long bursts climb off target.

/obj/item/gun/ballistic/modern
	/// Holding the button keeps it firing.
	var/full_auto = FALSE
	/// Deciseconds between rounds.
	var/auto_delay = 2
	/// How much the last rounds have shaken the aim, in degrees.
	var/sustained_error = 0
	/// world.time of the last round.
	var/last_round_time = 0
	/// What the cursor is on while the button is held.
	var/atom/auto_target
	/// Mouse parameters that go with it: bullets fly toward the cursor, not toward the middle of the target.
	var/auto_params
	/// Goes up whenever the button is pressed or let go, which ends whatever firing was under way.
	var/auto_press = 0
	/// Rounds were fired while the button was held, so letting go should not fire one more.
	var/skip_release_shot = FALSE

/obj/item/gun/ballistic/modern/action/rifle/lewis
	full_auto = TRUE

/obj/item/gun/ballistic/modern/action/rifle/dp47
	full_auto = TRUE
	auto_delay = 1.5

/obj/item/gun/ballistic/modern/action/pistol/commandant
	full_auto = TRUE
	auto_delay = 1.5

/obj/item/gun/ballistic/modern/action/pistol/mpcolt
	full_auto = TRUE

/obj/item/gun/ballistic/modern/action/pistol/risvocarb
	full_auto = TRUE

/obj/item/gun/ballistic/modern/Destroy()
	auto_target = null
	return ..()

/// What is left of the shake from the last rounds. The first few rounds of a burst are free.
/obj/item/gun/ballistic/modern/proc/get_sustained_error()
	return max(0, get_shake() - WW2_SUSTAINED_FREE)

/obj/item/gun/ballistic/modern/proc/get_shake()
	return max(0, sustained_error - max(0, world.time - last_round_time - WW2_SUSTAINED_GRACE) * WW2_SUSTAINED_RECOVERY)

/// Called for every round fired.
/obj/item/gun/ballistic/modern/proc/add_shake()
	sustained_error = min(get_shake() + WW2_SUSTAINED_PER_ROUND, WW2_SUSTAINED_FREE + WW2_SUSTAINED_MAX)
	last_round_time = world.time

/obj/item/gun/ballistic/modern/canItemMouseDown(object, location, params)
	return full_auto ? src : ..()

/obj/item/gun/ballistic/modern/onMouseDown(object, location, params, mob/living/user)
	auto_press++
	skip_release_shot = FALSE
	if(!full_auto || !isliving(user) || !user.a_intent?.tranged)
		return
	var/list/modifiers = params2list(params)
	if(!modifiers["left"] || modifiers["right"] || modifiers["middle"] || modifiers["shift"] || modifiers["ctrl"] || modifiers["alt"])
		return
	auto_target = null
	track_cursor(object, params)
	INVOKE_ASYNC(src, PROC_REF(fire_while_held), user, auto_press)

/obj/item/gun/ballistic/modern/onMouseDrag(src_object, over_object, src_location, over_location, params, mob)
	track_cursor(over_object, params)

/obj/item/gun/ballistic/modern/onMouseUp(object, location, params, mob)
	auto_press++
	auto_target = null

/obj/item/gun/ballistic/modern/proc/track_cursor(atom/object, params)
	if(!isatom(object))
		return
	if(istype(object, /atom/movable/screen))
		if(istype(object, /atom/movable/screen/click_catcher) && auto_target) // darkness: aim there, at whatever was last seen
			auto_params = params
		return
	if(!isturf(object) && !isturf(object.loc)) // something in a bag or a hand
		return
	auto_target = object
	auto_params = params

/obj/item/gun/ballistic/modern/proc/fire_while_held(mob/living/user, press)
	stoplag(1) // the press is still being handled, and has not started the aim yet
	while(press == auto_press && can_keep_firing(user))
		var/atom/target = auto_target
		if(user.client.chargedprog < 100 || !can_fire_at(target, user))
			stoplag(1)
			continue
		user.face_atom(target)
		skip_release_shot = TRUE
		prefire_empty_checks()
		var/fired = process_fire(target, user, TRUE, auto_params)
		postfire_empty_checks(fired)
		if(!fired)
			return
		sleep(auto_delay)

/obj/item/gun/ballistic/modern/proc/can_keep_firing(mob/living/user)
	if(QDELETED(src) || QDELETED(user) || !user.client?.charging || user.incapacitated() || user.get_active_held_item() != src)
		return FALSE
	if(longarm && user.get_inactive_held_item())
		return FALSE
	return can_trigger_gun(user)

/obj/item/gun/ballistic/modern/proc/can_fire_at(atom/target, mob/living/user)
	if(QDELETED(target) || target == user || !get_turf(target))
		return FALSE
	return ismob(target) || !user.Adjacent(target) // the same rule as for single shots
