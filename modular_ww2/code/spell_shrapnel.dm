// Spells that explode throw the fragments of a hand grenade (explosives.dm), which meet armor like any bullet.
// Only when a player casts them, and never into the caster.

/obj/projectile/bullet/modern/pellet/shrapnel/spell
	name = "blast fragment"
	caliber_name = null // listed once, as a grenade's
	ignore_source_check = FALSE

/// Fragments in every direction from where a spell goes off.
/proc/spell_shrapnel(turf/epicenter, radius, mob/caster)
	if(!isturf(epicenter) || !ismob(caster) || !caster.client)
		return
	ww2_throw_shrapnel(epicenter, radius, caster, /obj/projectile/bullet/modern/pellet/shrapnel/spell, WW2_SPELL_CONTACT_FRAGMENTS)

/// The same where this projectile hits. Against a wall they start on this side of it.
/obj/projectile/proc/throw_spell_shrapnel(atom/target, radius)
	spell_shrapnel(isliving(target) ? get_turf(target) : get_turf(src), radius, firer)
