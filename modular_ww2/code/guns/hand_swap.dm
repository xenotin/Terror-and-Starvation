// Dragging a held gun onto the other hand moves it there.

/obj/item/gun/ballistic/modern/MouseDrop(atom/over_object)
	var/mob/living/carbon/user = usr
	if(iscarbon(user) && loc == user)
		var/target_index = 0
		if(istype(over_object, /atom/movable/screen/inventory/hand))
			var/atom/movable/screen/inventory/hand/hand_box = over_object
			target_index = hand_box.held_index
		else if(isitem(over_object) && over_object != src) // the other hand's item covers its box
			target_index = user.get_held_index_of_item(over_object)
		if(target_index)
			move_to_hand(user, target_index)
			return
	return ..()

/// Moves this gun into the given hand, trading places with whatever is there.
/obj/item/gun/ballistic/modern/proc/move_to_hand(mob/living/carbon/user, target_index)
	var/current_index = user.get_held_index_of_item(src)
	if(!current_index || current_index == target_index || user.incapacitated())
		return FALSE
	if(!user.has_hand_for_held_index(target_index))
		to_chat(user, span_warning("I have no hand there to hold [src]."))
		return FALSE
	var/obj/item/other = user.get_item_for_held_index(target_index)
	if(HAS_TRAIT(src, TRAIT_NODROP) || (other && (HAS_TRAIT(other, TRAIT_NODROP) || (other.item_flags & (ABSTRACT|DROPDEL)))))
		to_chat(user, span_warning("My other hand is busy."))
		return FALSE
	var/was_active = (user.active_hand_index == current_index)
	if(wielded || altgripped)
		ungrip(user, FALSE)
	if(other && (other.wielded || other.altgripped))
		other.ungrip(user, FALSE)
	if(other && !user.temporarilyRemoveItemFromInventory(other))
		return FALSE
	if(!user.temporarilyRemoveItemFromInventory(src))
		if(other && !user.put_in_hand(other, target_index))
			other.forceMove(user.drop_location())
		return FALSE
	if(!user.put_in_hand(src, target_index))
		forceMove(user.drop_location())
	if(other && !QDELETED(other) && !user.put_in_hand(other, current_index))
		other.forceMove(user.drop_location())
	if(was_active) // keep the gun ready to fire
		user.swap_hand(target_index)
	add_fingerprint(user)
	return TRUE

/// Without this, letting go of the mouse over the other hand's item would also use the gun on it.
/obj/item/should_click_on_mouse_up(atom/original_object)
	if(original_object != src && istype(original_object, /obj/item/gun/ballistic/modern) && ismob(loc) && loc == original_object.loc)
		return FALSE
	return ..()
