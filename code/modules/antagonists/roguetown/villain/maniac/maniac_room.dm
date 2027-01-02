// From Ratwood-Keep (https://github.com/Rotwood-Vale/Ratwood-Keep), AGPL-3.0. Adapted where this codebase differs, see modular_ww2/README.md.

// Where the maniac wakes up. It was part of Ratwood-Keep's underworld map, which this codebase does not have,
// so it is built on the reserved level when somebody actually wins.

/turf/open/floor/maniac
	name = "floor"
	icon = 'icons/roguetown/maniac/dreamer_floors.dmi'
	icon_state = "polar"

/turf/open/floor/maniac/damaged
	icon_state = "ldamaged1"

/turf/open/floor/maniac/damaged/Initialize(mapload)
	. = ..()
	icon_state = "ldamaged[rand(1, 4)]"

/obj/structure/maniac_airlock
	name = "airlock"
	icon = 'icons/roguetown/maniac/dreamer_structures.dmi'
	icon_state = "door_closed"
	density = TRUE
	opacity = TRUE
	anchored = TRUE
	resistance_flags = INDESTRUCTIBLE

/area/rogue/underworld/aeon
	name = "the Aeon"
	first_time_text = null

/// Builds the room and returns its landmark, or null if there was no space for it.
/proc/build_treyliam_room()
	// top row first. # wall, D airlock, L lit floor, T the throne
	var/static/list/plan = list(
		"#D###D#",
		"#.....#",
		"#L...L#",
		"#..T..#",
		"#.....#",
		"#.....#",
		"#.L.L.#",
		"#######",
	)
	var/rows = length(plan)
	var/columns = length(plan[1])
	var/datum/turf_reservation/space = SSmapping.RequestBlockReservation(columns, rows)
	if(!space)
		return null
	var/area/room_area = new /area/rogue/underworld/aeon()
	var/turf/corner = locate(space.bottom_left_coords[1], space.bottom_left_coords[2], space.bottom_left_coords[3])
	for(var/row in 1 to rows)
		for(var/column in 1 to columns)
			var/turf/spot = locate(corner.x + column - 1, corner.y + rows - row, corner.z)
			var/symbol = copytext(plan[row], column, column + 1)
			room_area.contents += spot
			switch(symbol)
				if("#")
					spot.ChangeTurf(/turf/closed/wall/mineral/rogue/pipe)
				if("D")
					spot = spot.ChangeTurf(/turf/open/floor/maniac)
					new /obj/structure/maniac_airlock(spot)
				else
					spot = spot.ChangeTurf(/turf/open/floor/maniac/damaged)
					if(symbol == "L")
						spot.set_light(4, 2, 1, l_color = "#cfe3ff")
					else if(symbol == "T")
						var/obj/structure/chair/wood/rogue/throne/seat = new(spot)
						seat.name = "cyberthrone"
						. = new /obj/effect/landmark/treyliam(spot)
