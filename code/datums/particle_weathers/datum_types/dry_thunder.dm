/particles/weather/static_spark
	icon_state = "spark"

	color = "#f8ff30"

	position = generator("box", list(-400, -300, 0), list(400, 300, 0))

	gravity = list(0, 0, 0)
	drift = generator("circle", 0, 0.6)

	scale = generator("num", 0.4, 0.7)

	lifespan = 50

	maxSpawning = 3
	minSpawning = 1

/datum/particle_weather/dry_thunderstorm
	name = "Dry Thunderstorm"
	desc = "Lightning without rain, la la description."
	particleEffectType = /particles/weather/static_spark
	warning_message = span_greenannounce("Dark clouds roll across the sky, echo's of thunder rumbling across the dry realm.")
	late_warning_message = span_greenannounce("Thunder cracks overhead, but no rain follows.")
	scale_vol_with_severity = TRUE
	weather_sounds = list(/datum/looping_sound/drythunder)
	indoor_weather_sounds = list(/datum/looping_sound/drythunder/indoors)

	minSeverity = 4
	maxSeverity = 100
	maxSeverityChange = 50
	severitySteps = 50
	immunity_type = TRAIT_RAINSTORM_IMMUNE
	probability = 40
	forecast_tag = "rain"

/datum/particle_weather/dry_thunderstorm/tick()
	lightning_volley(10)
