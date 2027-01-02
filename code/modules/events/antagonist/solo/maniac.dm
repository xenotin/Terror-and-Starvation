// Never rolls by itself: Ratwood-Keep had the random roll switched off too. Admins start it from "Trigger Event" or the traitor panel.
/datum/round_event_control/antagonist/solo/maniac
	name = "Maniac"
	tags = list(
		TAG_COMBAT,
		TAG_HAUNTED,
		TAG_VILLIAN,
	)
	roundstart = TRUE
	antag_flag = ROLE_MANIAC

	weight = 0
	max_occurrences = 1

	base_antags = 1
	maximum_antags = 1

	earliest_start = 0 SECONDS

	typepath = /datum/round_event/antagonist/solo/maniac
	antag_datum = /datum/antagonist/maniac

	restricted_roles = list("Grand Duke", "Consort")

/datum/round_event/antagonist/solo/maniac
