// Picks what an explosion sounds like by its size. Called by /datum/explosion in code/datums/explosion.dm.
// The sounds come from IS12-Warfare and Temperance13, see CREDITS.md. The lists are in code/__DEFINES/ww2_firearms.dm.

/// Swaps Ratwood's regular explosion noises for ones that fit the blast. Anything else, such as a fireball's whoosh, is left alone.
/proc/ww2_explosion_sound(original, devastation_range, heavy_impact_range, light_impact_range)
	var/static/list/bursting_bottles = list(
		'sound/misc/explode/bottlebomb (1).ogg',
		'sound/misc/explode/bottlebomb (2).ogg',
	)
	var/static/list/regular_noises = list(
		'sound/misc/explode/explosion.ogg',
		'sound/misc/explode/explosiongreat.ogg',
		'sound/misc/explode/explosionclose (1).ogg',
		'sound/misc/explode/explosionclose (2).ogg',
		'sound/misc/explode/explosionclose (3).ogg',
		'sound/misc/explode/bomb.ogg',
	)
	if(original in bursting_bottles)
		if(devastation_range <= 0 && heavy_impact_range <= 0 && light_impact_range <= 0)
			return original // only fire, so only glass
	else if(!(original in regular_noises))
		return original
	if(devastation_range >= 2)
		return pick(WW2_SOUND_EXPLOSION_HUGE)
	if(devastation_range >= 1 || heavy_impact_range >= 1)
		return pick(WW2_SOUND_EXPLOSION_BIG)
	return pick(WW2_SOUND_EXPLOSION_SMALL)

/// What people outside the blast hear.
/proc/ww2_far_explosion_sound(devastation_range)
	if(devastation_range >= 1)
		return pick(WW2_SOUND_EXPLOSION_FAR_BIG)
	return pick(WW2_SOUND_EXPLOSION_FAR_SMALL)

/// How many tiles away the blast itself can be heard, fading gently.
/proc/ww2_explosion_near_range(max_range)
	return max(max_range + 14, WW2_EXPLOSION_NEAR_RANGE)

/// How many tiles away its distant rumble can be heard. Fire without a blast has none.
/proc/ww2_explosion_far_range(devastation_range, heavy_impact_range, light_impact_range)
	. = heavy_impact_range * 5 + devastation_range * 209 // Ratwood's own rule, for big bombs
	if(devastation_range >= 1 || heavy_impact_range >= 1)
		return max(., WW2_EXPLOSION_FAR_RANGE_BIG)
	if(light_impact_range >= 1)
		return max(., WW2_EXPLOSION_FAR_RANGE_SMALL)
