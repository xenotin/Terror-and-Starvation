// The visor display of the EXHUMATION suit. All art was drawn for this module.

/// Tiles covered by the motion tracker, in each direction.
#define CASKET_TRACKER_RANGE 10
#define CASKET_TEXT(TXT, CLR) ("<span style='font-family:\"Small Fonts\";font-size:7px;line-height:1.5;-dm-text-outline:1px black;color:" + (CLR) + "'>" + (TXT) + "</span>")

/atom/movable/screen/casket
	icon = 'modular_ww2/icons/casket/casket.dmi'
	plane = HUD_PLANE
	layer = HUD_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/atom/movable/screen/casket/rune
	icon_state = "rune"
	screen_loc = "CENTER-7:224,CENTER-7:440"

/atom/movable/screen/casket/gauge
	icon = 'modular_ww2/icons/casket/gauge.dmi'
	icon_state = "20"
	screen_loc = "CENTER-7:144,CENTER-7:414"

/atom/movable/screen/casket/warning
	screen_loc = "CENTER-7:144,CENTER-7:388"
	icon_state = "blank"
	maptext_width = 192
	maptext_height = 24

/atom/movable/screen/casket/tracker
	icon = 'modular_ww2/icons/casket/tracker.dmi'
	icon_state = "tracker"
	screen_loc = "CENTER-7:30,CENTER-7:42"

/atom/movable/screen/casket/panel
	icon = 'modular_ww2/icons/casket/panel.dmi'
	icon_state = "panel"
	screen_loc = "CENTER-7:322,CENTER-7:22"
	maptext_x = 8
	maptext_width = 70
	maptext_height = 92

/atom/movable/screen/casket/values
	icon_state = "blank"
	screen_loc = "CENTER-7:386,CENTER-7:22"
	layer = HUD_LAYER + 0.1
	maptext_width = 56
	maptext_height = 92

/obj/item/storage/backpack/rogue/ordinator_casket
	/// Visor elements by name.
	var/list/hud_elements
	/// Where everyone nearby stood a second ago, so the tracker only shows what moves.
	var/list/tracked_positions

/// Puts the display on the wearer's screen, again if they logged back in.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/refresh_hud()
	if(!hud_elements)
		hud_elements = list(
			"rune" = new /atom/movable/screen/casket/rune,
			"gauge" = new /atom/movable/screen/casket/gauge,
			"warning" = new /atom/movable/screen/casket/warning,
			"tracker" = new /atom/movable/screen/casket/tracker,
			"panel" = new /atom/movable/screen/casket/panel,
			"values" = new /atom/movable/screen/casket/values,
		)
	update_hud()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/clear_hud()
	for(var/element in hud_elements)
		var/atom/movable/screen/screen_object = hud_elements[element]
		if(wearer?.client)
			wearer.client.screen -= screen_object
		qdel(screen_object)
	hud_elements = null
	tracked_positions = null

/obj/item/storage/backpack/rogue/ordinator_casket/proc/update_hud()
	if(!wearer?.client || !hud_elements)
		return
	for(var/element in hud_elements)
		wearer.client.screen |= hud_elements[element]
	var/armor_percent = get_armor_percent()
	var/vitals_percent = get_vitals_percent()

	var/atom/movable/screen/gauge = hud_elements["gauge"]
	gauge.icon_state = "[armor_percent ? clamp(CEILING(armor_percent / 5, 1), 1, 20) : 0]"

	var/atom/movable/screen/warning = hud_elements["warning"]
	var/alarm
	if(vitals_percent <= 30)
		alarm = "VITALS FAILING"
	else if(armor_percent <= 30)
		alarm = "ARMOR FAILING"
	var/alarm_color = CASKET_COLOR_ALARM
	if(!alarm && mending)
		alarm = "MENDING FLESH"
		alarm_color = CASKET_COLOR
	warning.maptext = alarm ? "<center>[CASKET_TEXT(alarm, alarm_color)]</center>" : null

	var/list/names = list(CASKET_TEXT("ARMOR", get_level_color(armor_percent)), CASKET_TEXT("VITALS", get_level_color(vitals_percent)))
	var/list/values = list(CASKET_TEXT("[armor_percent]%", get_level_color(armor_percent)), CASKET_TEXT("[vitals_percent]%", get_level_color(vitals_percent)))
	for(var/datum/action/casket/power as anything in powers)
		if(!power.hud_name)
			continue
		var/list/status = power.get_status()
		names += CASKET_TEXT(power.hud_name, status[2])
		values += CASKET_TEXT(status[1], status[2])
	var/atom/movable/screen/panel = hud_elements["panel"]
	panel.maptext = names.Join("<br>")
	var/atom/movable/screen/value_column = hud_elements["values"]
	value_column.maptext = "<div align='right'>[values.Join("<br>")]</div>"
	update_tracker()

/obj/item/storage/backpack/rogue/ordinator_casket/proc/get_level_color(percent)
	if(percent <= 30)
		return CASKET_COLOR_ALARM
	if(percent <= 60)
		return CASKET_COLOR_ACTIVE
	return CASKET_COLOR

/// Health or blood, whichever is worse, from 0 to 100.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/get_vitals_percent()
	return clamp(round(100 * min(wearer.health / max(wearer.maxHealth, 1), wearer.blood_volume / BLOOD_VOLUME_NORMAL)), 0, 100)

/// Shows a blip for every living thing that moved in the last second, unless it is sneaking or invisible.
/obj/item/storage/backpack/rogue/ordinator_casket/proc/update_tracker()
	var/atom/movable/screen/tracker = hud_elements["tracker"]
	var/turf/center = get_turf(wearer)
	var/list/positions = list()
	var/list/blips = list()
	for(var/mob/living/contact in range(CASKET_TRACKER_RANGE, center))
		if(contact == wearer || contact.stat == DEAD)
			continue
		var/turf/position = get_turf(contact)
		var/key = REF(contact)
		positions[key] = position
		var/turf/previous = tracked_positions?[key]
		if(!previous || previous == position)
			continue
		if(contact.m_intent == MOVE_INTENT_SNEAK || contact.alpha < 100 || contact.invisibility > wearer.see_invisible)
			continue
		var/offset_x = position.x - center.x
		var/offset_y = position.y - center.y
		if(offset_x * offset_x + offset_y * offset_y > CASKET_TRACKER_RANGE * CASKET_TRACKER_RANGE)
			continue
		var/mutable_appearance/blip = mutable_appearance('modular_ww2/icons/casket/casket.dmi', "blip")
		blip.pixel_x = round(37 + offset_x * 3.3, 1)
		blip.pixel_y = round(37 + offset_y * 3.3, 1)
		blips += blip
	tracked_positions = positions
	tracker.overlays = blips

#undef CASKET_TRACKER_RANGE
#undef CASKET_TEXT
