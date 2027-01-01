// Ported from Temperance13 (https://github.com/zeratino/TEMPERANCE13), AGPL-3.0. See modular_ww2/README.md.

/datum/intent/shoot/modern
	chargedrain = 0
	/// Shortest aim time before the multipliers are applied.
	var/aim_floor = 0.5
	/// Weapon class multiplier on aim time.
	var/aim_mult = 1

/datum/intent/shoot/modern/get_chargetime()
	var/marksmanship = mastermob ? mastermob.get_marksmanship() : 0.5
	return max(aim_floor, WW2_AIM_BASE) * WW2_AIM_TIME_MULT * aim_mult * (WW2_AIM_SLOWEST - (WW2_AIM_SLOWEST - WW2_AIM_FASTEST) * marksmanship)

/datum/intent/shoot/modern/rifle
	aim_mult = 0.66

/datum/intent/shoot/modern/revolver
	aim_floor = 0.1
	aim_mult = 0.1

/datum/intent/shoot/modern/shotgun
	aim_floor = 3
