// The sounds of taking a gun in hand and slinging or holstering it, done the way IS12-Warfare does. Sounds used with permission, see CREDITS.md.
// Nobody hears or notices it from someone sneaking, as with every other item.

/obj/item/gun/ballistic/modern
	pickup_sound = null // played below instead, at IS12's volume
	equip_sound = null
	/// It was in someone's hands when it last moved.
	var/was_in_hands = FALSE
	/// world.time at which it last left a hand or slot.
	var/last_released = 0

/obj/item/gun/ballistic/modern/dropped(mob/user, silent = FALSE)
	last_released = world.time
	return ..()

/obj/item/gun/ballistic/modern/equipped(mob/user, slot, initial = FALSE)
	. = ..()
	var/swapped_hands = was_in_hands && last_released == world.time
	was_in_hands = user.is_holding(src)
	if(initial || user.m_intent == MOVE_INTENT_SNEAK || !isturf(user.loc))
		return
	if(!was_in_hands)
		if(slot != SLOT_IN_BACKPACK) // bags make their own sound
			playsound(user, 'modular_ww2/sound/is12/gun_equip.ogg', 50, FALSE)
		return
	playsound(user, pick(WW2_SOUND_GUN_GRAB), 50, FALSE)
	if(!swapped_hands)
		user.visible_message(span_danger("<i>[user] grabs a weapon!</i>"))
