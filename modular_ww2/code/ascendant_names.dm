// Saying the name of an Ascendant out loud: the world wavers before the speaker's eyes, and the name burns in everyone's chat.

/// Each Ascendant's name and how it looks in the chat. The animations are in tgui/packages/tgui-panel/styles/tgchat/chat-dark.scss.
GLOBAL_LIST_INIT(ascendant_name_styles, list(
	"Zizo" = "color:#b14cff;text-shadow:0 0 4px #7a1fa2,0 0 9px #4b0082;",
	"Graggar" = "color:#ff2a1a;text-shadow:0 0 4px #a30000,0 0 9px #5c0000;",
	"Matthios" = "color:#ffd24a;text-shadow:0 0 4px #c98a00,0 0 9px #6b4700;",
	"Baotha" = "color:#ff6ad5;text-shadow:0 0 4px #d1149a,0 0 9px #7a005a;",
))

/// Name = regex for it as a whole word, so that Zizoids and Graggarites don't count.
/proc/get_ascendant_name_patterns()
	var/static/list/patterns
	if(!patterns)
		patterns = list()
		for(var/god in GLOB.ascendant_name_styles)
			patterns[god] = regex("\\b([god])\\b", "gi")
	return patterns

/proc/names_ascendant(message)
	for(var/god in GLOB.ascendant_name_styles)
		if(findtext(message, get_ascendant_name_patterns()[god]))
			return TRUE
	return FALSE

/// Dresses up every Ascendant's name in a message that is ready for the chat. Speech in a language the listener doesn't know is garbled by now, names and all.
/proc/mark_ascendant_names(message)
	for(var/god in GLOB.ascendant_name_styles)
		if(!findtext(message, god))
			continue
		message = replacetext(message, get_ascendant_name_patterns()[god], "<span class='ascendant ascendant_[lowertext(god)]' style='font-weight:bold;[GLOB.ascendant_name_styles[god]]'>$1</span>")
	return message

/// What wavers: floors, walls and everything standing on them. Not the screen's buttons.
#define WAVERING_PLANES list(FLOOR_PLANE, WALL_PLANE, GAME_PLANE_LOWER, GAME_PLANE, GAME_PLANE_FOV_HIDDEN, GAME_PLANE_UPPER)

/// The world ripples for this mob alone. Starts over if it already does.
/mob/proc/waver_world()
	if(!client || !hud_used)
		return
	for(var/plane_number in WAVERING_PLANES)
		var/atom/movable/screen/plane_master/layer_master = hud_used.plane_masters["[plane_number]"]
		if(!layer_master)
			continue
		layer_master.backdrop(src) // back to normal first
		// Straight into the list, because add_filter() would throw out the filters that backdrop() sets up
		layer_master.filters += filter(type = "wave", x = 0, y = 48, size = 0, offset = 0, flags = WAVE_SIDEWAYS)
		var/wave = layer_master.filters[length(layer_master.filters)]
		animate(wave, size = 5, offset = 1, time = 0.5 SECONDS)
		animate(offset = 4, time = ASCENDANT_WAVER_TIME - 1 SECONDS)
		animate(size = 0, offset = 5, time = 0.5 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(steady_world)), ASCENDANT_WAVER_TIME, TIMER_UNIQUE | TIMER_OVERRIDE)

/mob/proc/steady_world()
	if(!hud_used)
		return
	for(var/plane_number in WAVERING_PLANES)
		var/atom/movable/screen/plane_master/layer_master = hud_used.plane_masters["[plane_number]"]
		layer_master?.backdrop(src)

#undef WAVERING_PLANES
