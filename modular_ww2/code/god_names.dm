// The names of the gods, said out loud, have a look of their own in the chat and in the words over the speaker's head.
// Naming an Ascendant also turns the world strange before the speaker's eyes, if they follow the Ten. Naming Psydon or one of the Ten never does.
// Psydonites hear all four Ascendants in the same blood red, since they are all enemies of Psydon.
// To followers of the Ten, Psydon is dead, and his name is only a word. To followers of the Ascendants it is hateful.

/// How each god's name looks in the chat. The animations are in tgui/packages/tgui-panel/styles/tgchat/chat-dark.scss.
GLOBAL_LIST_INIT(god_name_styles, list(
	// The Ascendants
	"Zizo" = "color:#b14cff;text-shadow:0 0 4px #7a1fa2,0 0 9px #4b0082;",
	"Graggar" = "color:#ff2a1a;text-shadow:0 0 4px #a30000,0 0 9px #5c0000;",
	"Matthios" = "color:#ffd24a;text-shadow:0 0 4px #c98a00,0 0 9px #6b4700;",
	"Baotha" = "color:#ff6ad5;text-shadow:0 0 4px #d1149a,0 0 9px #7a005a;",
	"Psydon" = "color:#c4e6ff;text-shadow:0 0 3px #5cb4ff,0 0 8px #2b8cff,0 0 14px #1a6cff;",
	// The Ten
	"Astrata" = "color:#fff3c4;text-shadow:0 0 4px #ffb347,0 0 9px #e07b00;",
	"Noc" = "color:#b9ccff;text-shadow:0 0 4px #5a78d6,0 0 9px #24357a;",
	"Dendor" = "color:#7ed957;text-shadow:0 0 4px #3a7d22,0 0 9px #1d4210;",
	"Abyssor" = "color:#3fd0d9;text-shadow:0 0 4px #0c7f94,0 0 9px #06404f;",
	"Ravox" = "color:#e3e9ee;text-shadow:0 0 4px #8d2f2f,0 0 9px #4a1414;",
	"Necra" = "color:#a9a3b8;text-shadow:0 0 4px #55506a,0 0 9px #1c1a26;",
	"Xylix" = "color:#ff9f43;text-shadow:0 0 4px #a34b00,0 0 9px #4d2300;",
	"Pestra" = "color:#c6d63a;text-shadow:0 0 4px #6f7d0e,0 0 9px #383f05;",
	"Malum" = "color:#ff7b2e;text-shadow:0 0 4px #b33600,0 0 9px #5e1a00;",
	"Eora" = "color:#ffc2cf;text-shadow:0 0 4px #d9637f,0 0 9px #82304a;",
))

/// The ones that are enemies of everybody else's gods.
GLOBAL_LIST_INIT(ascendant_names, list("Zizo", "Graggar", "Matthios", "Baotha"))

/// Psydon's name in the ears of those who follow an Ascendant.
#define HATED_NAME "Hated"
#define HATED_NAME_STYLE "color:#ff1414;text-shadow:0 0 4px #ff0000,0 0 10px #8a0000;"

/// Name = regex for it as a whole word, so that Zizoids and Graggarites don't count.
/proc/get_god_name_patterns()
	var/static/list/patterns
	if(!patterns)
		patterns = list()
		for(var/god in GLOB.god_name_styles)
			patterns[god] = regex("\\b([god])\\b", "gi")
	return patterns

/// Which of these gods the message names first, or null.
/proc/find_god_name(message, list/gods)
	var/first = 0
	for(var/god in gods)
		var/position = findtext(message, get_god_name_patterns()[god])
		if(position && (!first || position < first))
			first = position
			. = god

/// The gods whose names mean something to this listener.
/proc/god_names_felt_by(mob/living/listener)
	if(isliving(listener) && listener.follows_the_ten())
		return GLOB.god_name_styles - "Psydon"
	return GLOB.god_name_styles

/// Whose colors and movement this god's name takes for the listener.
/proc/god_style_for(god, mob/living/listener)
	if(!isliving(listener))
		return god
	if((god in GLOB.ascendant_names) && istype(listener.patron, /datum/patron/old_god))
		return "Graggar"
	if(god == "Psydon" && istype(listener.patron, /datum/patron/inhumen))
		return HATED_NAME
	return god

/// Dresses up every god's name in a message that is ready for the chat. Speech in a language the listener doesn't know is garbled by now, names and all.
/proc/mark_god_names(message, mob/listener)
	for(var/god in god_names_felt_by(listener))
		if(!findtext(message, god))
			continue
		var/style = god_style_for(god, listener)
		message = replacetext(message, get_god_name_patterns()[god], "<span class='god_name god_[lowertext(style)]' style='font-weight:bold;[style == HATED_NAME ? HATED_NAME_STYLE : GLOB.god_name_styles[style]]'>$1</span>")
	return message

/// The words over somebody's head can't move one by one like in the chat, so all of them do, for about two seconds. Each ends where it began.
/datum/chatmessage/proc/move_like_god(god)
	var/rest = message.pixel_y
	switch(god)
		if("Zizo") // jumps and fades in and out
			animate(message, pixel_x = 2, time = 2, easing = JUMP_EASING, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 4)
				animate(pixel_x = rand(-3, 3), alpha = 70, time = 2, easing = JUMP_EASING)
				animate(pixel_x = rand(-1, 1), alpha = 150, time = 3, easing = JUMP_EASING)
			animate(pixel_x = 0, alpha = 150, time = 1)
		if("Graggar") // shakes
			animate(message, pixel_x = 1, time = 0.5, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 18)
				animate(pixel_x = -1, time = 0.5)
				animate(pixel_x = 1, time = 0.5)
			animate(pixel_x = 0, time = 0.5)
		if("Matthios") // gleams
			animate(message, color = "#ffe9a3", alpha = 255, time = 5, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(color = "#ffffff", alpha = 150, time = 5, easing = SINE_EASING)
			animate(color = "#ffe9a3", alpha = 255, time = 5, easing = SINE_EASING)
			animate(color = "#ffffff", alpha = 150, time = 5, easing = SINE_EASING)
		if("Baotha") // sways
			animate(message, pixel_x = 3, time = 3, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 2)
				animate(pixel_x = -3, time = 5, easing = SINE_EASING)
				animate(pixel_x = 3, time = 5, easing = SINE_EASING)
			animate(pixel_x = 0, time = 3, easing = SINE_EASING)
		if(HATED_NAME) // trembles
			animate(message, pixel_x = 1, time = 1, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 7)
				animate(pixel_x = -1, pixel_y = rest + rand(-1, 1), time = 1)
				animate(pixel_x = 1, pixel_y = rest + rand(-1, 1), time = 1)
			animate(pixel_x = 0, pixel_y = rest, time = 1)
		// Psydon and the Ten are gentler
		if("Psydon") // like Astrata, but brighter and slower to fade
			animate(message, pixel_y = rest + 4, color = "#8fcbff", alpha = 255, time = 8, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(alpha = 255, time = 6)
			animate(pixel_y = rest, color = "#ffffff", alpha = 150, time = 10, easing = SINE_EASING)
		if("Astrata") // rises and brightens like the sun
			animate(message, pixel_y = rest + 3, color = "#fff0b8", alpha = 255, time = 9, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(pixel_y = rest, color = "#ffffff", alpha = 150, time = 9, easing = SINE_EASING)
		if("Noc") // wanes and waxes
			animate(message, alpha = 50, time = 7, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(alpha = 230, time = 7, easing = SINE_EASING)
			animate(alpha = 150, time = 5, easing = SINE_EASING)
		if("Dendor") // sprouts in spurts
			animate(message, pixel_y = rest + 1, time = 2, easing = BACK_EASING, flags = ANIMATION_PARALLEL)
			animate(pixel_y = rest + 1, time = 2)
			animate(pixel_y = rest + 3, pixel_x = 1, time = 2, easing = BACK_EASING)
			animate(pixel_y = rest + 3, time = 2)
			animate(pixel_y = rest + 4, pixel_x = -1, time = 2, easing = BACK_EASING)
			animate(pixel_y = rest, pixel_x = 0, time = 8, easing = SINE_EASING)
		if("Abyssor") // rides the swell
			animate(message, pixel_y = rest + 2, pixel_x = 1, time = 4, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 2)
				animate(pixel_y = rest - 2, pixel_x = -1, time = 5, easing = SINE_EASING)
				animate(pixel_y = rest + 2, pixel_x = 1, time = 5, easing = SINE_EASING)
			animate(pixel_y = rest, pixel_x = 0, time = 3, easing = SINE_EASING)
		if("Ravox") // strikes once
			animate(message, pixel_x = -3, time = 3, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(pixel_x = 4, alpha = 255, time = 1)
			animate(pixel_x = 0, time = 2)
			animate(alpha = 150, time = 8)
		if("Necra") // drifts up like a ghost
			animate(message, pixel_y = rest + 5, alpha = 50, time = 11, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(pixel_y = rest, alpha = 150, time = 8, easing = SINE_EASING)
		if("Xylix") // hops about, changing color
			animate(message, pixel_y = rest + 4, pixel_x = 2, color = "#a8ffd0", time = 2, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			animate(pixel_y = rest, pixel_x = 3, color = "#ffd0f4", time = 2, easing = SINE_EASING)
			animate(pixel_y = rest + 4, pixel_x = -1, color = "#b9d4ff", time = 2, easing = SINE_EASING)
			animate(pixel_y = rest, pixel_x = -3, color = "#fff6a8", time = 2, easing = SINE_EASING)
			animate(pixel_y = rest + 4, pixel_x = -1, color = "#ffc2b0", time = 2, easing = SINE_EASING)
			animate(pixel_y = rest, pixel_x = 0, color = "#ffffff", time = 2, easing = SINE_EASING)
		if("Pestra") // sags and twitches
			animate(message, pixel_y = rest - 3, color = "#dfeb9a", time = 8, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 3)
				animate(pixel_x = pick(-1, 1), time = 1)
				animate(pixel_x = 0, time = 2)
			animate(pixel_y = rest, color = "#ffffff", time = 4, easing = SINE_EASING)
		if("Malum") // three blows of a hammer
			animate(message, pixel_y = rest + 2, time = 2, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 3)
				animate(pixel_y = rest - 2, color = "#ffd0a0", alpha = 255, time = 1)
				animate(pixel_y = rest + 2, color = "#ffffff", alpha = 150, time = 4, easing = SINE_EASING)
			animate(pixel_y = rest, time = 2)
		if("Eora") // a heartbeat
			animate(message, alpha = 255, pixel_y = rest + 1, time = 1.5, flags = ANIMATION_PARALLEL)
			for(var/i in 1 to 2)
				animate(alpha = 170, pixel_y = rest, time = 1.5)
				animate(alpha = 255, pixel_y = rest + 1, time = 1.5)
				animate(alpha = 150, pixel_y = rest, time = 5, easing = SINE_EASING)
				animate(alpha = 255, pixel_y = rest + 1, time = 1.5)
			animate(alpha = 150, pixel_y = rest, time = 2)

/// What wavers: floors, walls and everything standing on them. Not the screen's buttons.
#define WAVERING_PLANES list(FLOOR_PLANE, WALL_PLANE, GAME_PLANE_LOWER, GAME_PLANE, GAME_PLANE_FOV_HIDDEN, GAME_PLANE_UPPER)

/// Leaves every color as it is. The tints below start from this and go back to it.
#define NO_TINT list(1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1)

/// Only they are shaken by naming an Ascendant, and only to them is Psydon dead.
/mob/living/proc/follows_the_ten()
	return istype(patron, /datum/patron/divine)

/// Hearing somebody else name an Ascendant troubles all who follow the Ten or Psydon, if they understood it.
/mob/living/proc/recoil_from_god_names(datum/language/message_language, raw_message)
	if(stat != CONSCIOUS || !can_hear() || !(follows_the_ten() || istype(patron, /datum/patron/old_god)))
		return
	if(message_language && !has_language(message_language) && !check_language_hear(message_language))
		return
	if(find_god_name(raw_message, GLOB.ascendant_names))
		add_stress(/datum/stressevent/heard_ascendant)

// Hearing another one only starts the time over.
/datum/stressevent/heard_ascendant
	timer = 5 MINUTES
	stressadd = 3
	desc = span_red("Someone spoke the name of an Ascendant. It chills me.")

/// The world turns strange for this mob alone, in the manner of the Ascendant they named. Starts over if it already has.
/mob/proc/waver_world(god)
	if(!client || !hud_used)
		return
	// Drawn up once, so that every layer of the world jerks the same way
	var/list/jerks = list()
	for(var/i in 1 to (ASCENDANT_WAVER_TIME / 2) - 1)
		jerks += list(list(pick(0, 0, 1, 2, 4), rand(0, 100) / 100))
	for(var/plane_number in WAVERING_PLANES)
		var/atom/movable/screen/plane_master/layer_master = hud_used.plane_masters["[plane_number]"]
		if(!layer_master)
			continue
		layer_master.backdrop(src) // back to normal first
		switch(god)
			if("Zizo")
				layer_master.waver_zizo(jerks)
			if("Graggar")
				layer_master.waver_graggar()
			if("Matthios")
				layer_master.waver_matthios()
			if("Baotha")
				layer_master.waver_baotha()
	addtimer(CALLBACK(src, PROC_REF(steady_world)), ASCENDANT_WAVER_TIME, TIMER_UNIQUE | TIMER_OVERRIDE)

// The filters go straight into the list, because add_filter() would throw out the ones that backdrop() sets up.
// Each is looked up only once all are in, and each ends where it began.

/// Zizo: reality tears. Thin strips of the world jerk sideways, and the light flickers violet.
/atom/movable/screen/plane_master/proc/waver_zizo(list/jerks)
	filters += filter(type = "wave", x = 0, y = 22, size = 0, offset = 0, flags = WAVE_SIDEWAYS)
	filters += filter(type = "color", color = NO_TINT)
	var/list/violet = list(0.84,0.02,0.17,0, 0.09,0.76,0.16,0, 0.05,0,1,0, 0,0,0,1)
	var/wave = filters[length(filters) - 1]
	var/tint = filters[length(filters)]
	animate(wave, size = 3, offset = 0.3, time = 2, easing = JUMP_EASING, flags = ANIMATION_PARALLEL)
	for(var/list/jerk as anything in jerks)
		animate(size = jerk[1], offset = jerk[2], time = 2, easing = JUMP_EASING)
	animate(tint, color = violet, time = 2, flags = ANIMATION_PARALLEL)
	for(var/i in 1 to 3)
		animate(color = NO_TINT, time = 2)
		animate(color = violet, time = 1)
		animate(color = violet, time = (ASCENDANT_WAVER_TIME - 20) / 3)
	animate(color = NO_TINT, time = 5)

/// Graggar: the ground quakes, and everything is washed in blood with every heartbeat.
/atom/movable/screen/plane_master/proc/waver_graggar()
	filters += filter(type = "wave", x = 0, y = 260, size = 0, offset = 0, flags = WAVE_SIDEWAYS)
	filters += filter(type = "color", color = NO_TINT)
	var/list/blood = list(1.05,0,0,0, 0.16,0.72,0.02,0, 0.1,0,0.72,0, 0,0,0,1)
	var/list/fading = list(1.02,0,0,0, 0.09,0.88,0.02,0, 0.05,0,0.88,0, 0,0,0,1)
	var/wave = filters[length(filters) - 1]
	var/tint = filters[length(filters)]
	animate(wave, size = 2, offset = 0.5, time = 1, flags = ANIMATION_PARALLEL)
	for(var/i in 2 to ASCENDANT_WAVER_TIME)
		animate(size = 2 * (1 - i / ASCENDANT_WAVER_TIME), offset = 0.5 * i, time = 1) // half a wave each tick throws it from side to side
	animate(tint, color = blood, time = 1, flags = ANIMATION_PARALLEL)
	for(var/i in 1 to 2)
		animate(color = fading, time = 8)
		animate(color = blood, time = 1)
	animate(color = NO_TINT, time = ASCENDANT_WAVER_TIME - 19)

/// Matthios: everything turns to gold, and rings run outward over it like over water in a wishing well.
/atom/movable/screen/plane_master/proc/waver_matthios()
	// The inventory takes up 5 tiles on the left, so the middle of the view is 80 pixels right of the middle of the screen
	filters += filter(type = "ripple", x = 80, y = 0, size = 9, radius = 0, repeat = 90, falloff = 1)
	filters += filter(type = "color", color = NO_TINT)
	var/list/gold = list(0.98,0.24,0.03,0, 0.21,0.82,0.03,0, 0.07,0.03,0.7,0, 0,0,0,1)
	var/list/gleam = list(1.12,0.37,0.09,0, 0.3,0.91,0.07,0, 0.1,0.07,0.74,0, 0,0,0,1)
	var/ripple = filters[length(filters) - 1]
	var/tint = filters[length(filters)]
	animate(ripple, radius = 360, time = ASCENDANT_WAVER_TIME - 5, flags = ANIMATION_PARALLEL)
	animate(radius = 420, size = 0, time = 5)
	animate(tint, color = gold, time = 5, flags = ANIMATION_PARALLEL)
	animate(color = gleam, time = 5, easing = SINE_EASING)
	animate(color = gold, time = 5, easing = SINE_EASING)
	animate(color = gleam, time = 5, easing = SINE_EASING)
	animate(color = NO_TINT, time = ASCENDANT_WAVER_TIME - 20)

/// Baotha: drunk. The world sways in slow, heavy waves, blurs, and blushes pink.
/atom/movable/screen/plane_master/proc/waver_baotha()
	filters += filter(type = "wave", x = 90, y = 120, size = 0, offset = 0)
	filters += filter(type = "blur", size = 0)
	filters += filter(type = "color", color = NO_TINT)
	var/list/pink = list(1,0.04,0.14,0, 0.14,0.84,0.14,0, 0.1,0.04,0.94,0, 0,0,0,1)
	var/wave = filters[length(filters) - 2]
	var/haze = filters[length(filters) - 1]
	var/tint = filters[length(filters)]
	animate(wave, size = 5, offset = 0.5, time = 8, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
	animate(offset = 1.3, time = ASCENDANT_WAVER_TIME - 16)
	animate(size = 0, offset = 1.8, time = 8, easing = SINE_EASING)
	animate(haze, size = 0.7, time = 10, easing = SINE_EASING, flags = ANIMATION_PARALLEL)
	animate(size = 0.3, time = 8, easing = SINE_EASING)
	animate(size = 0, time = ASCENDANT_WAVER_TIME - 18)
	animate(tint, color = pink, time = 8, flags = ANIMATION_PARALLEL)
	animate(color = pink, time = ASCENDANT_WAVER_TIME - 16)
	animate(color = NO_TINT, time = 8)

/mob/proc/steady_world()
	if(!hud_used)
		return
	for(var/plane_number in WAVERING_PLANES)
		var/atom/movable/screen/plane_master/layer_master = hud_used.plane_masters["[plane_number]"]
		layer_master?.backdrop(src)

#undef HATED_NAME
#undef HATED_NAME_STYLE
#undef WAVERING_PLANES
#undef NO_TINT
