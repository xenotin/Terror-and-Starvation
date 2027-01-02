// What spells that explode do on top of their own damage, and the stun of lightning. Only when a player casts them, and never to the caster.
//
// Some throw the fragments of a hand grenade (explosives.dm), which meet armor like any bullet.

/obj/projectile/bullet/modern/pellet/shrapnel/spell
	name = "blast fragment"
	caliber_name = null // listed once, as a grenade's
	ignore_source_check = FALSE

/// Fragments in every direction from where a spell goes off.
/proc/spell_shrapnel(turf/epicenter, radius, mob/caster)
	if(!isturf(epicenter) || !ismob(caster) || !caster.client)
		return
	spell_concussion(epicenter, caster)
	ww2_throw_shrapnel(epicenter, radius, caster, /obj/projectile/bullet/modern/pellet/shrapnel/spell, WW2_SPELL_CONTACT_FRAGMENTS)

/// The same where this projectile hits. Against a wall they start on this side of it.
/obj/projectile/proc/throw_spell_shrapnel(atom/target, radius)
	spell_shrapnel(isliving(target) ? get_turf(target) : get_turf(src), radius, firer)

/// The blast rings the ears of everyone who can hear it from close by, and rattles their aim like gunfire does.
/proc/spell_concussion(turf/epicenter, mob/caster)
	if(!isturf(epicenter) || !ismob(caster) || !caster.client)
		return
	for(var/mob/living/victim in hearers(WW2_CONCUSSION_RANGE, epicenter))
		if(victim == caster)
			continue
		var/near = get_dist(victim, epicenter) <= WW2_CONCUSSION_RANGE_NEAR
		victim.take_gun_noise(near ? WW2_CONCUSSION_NOISE_NEAR : WW2_CONCUSSION_NOISE)
		victim.suppress(near ? WW2_CONCUSSION_SUPPRESSION_NEAR : WW2_CONCUSSION_SUPPRESSION, message = "THE BLAST RATTLES ME! I can barely keep my aim!")

/mob/living
	/// world.time until which lightning can't stun this mob again.
	var/lightning_stun_immunity = 0

/// Drops the victim of a fulgurmancer's spell to the ground, unable to act. After a big one they are safe from the next for a while.
/// Bolts too brief to lock anyone down neither need that nor give it.
/mob/living/proc/lightning_hardstun(mob/caster, duration, limited = TRUE)
	if(!ismob(caster) || !caster.client || stat == DEAD || HAS_TRAIT(src, TRAIT_SHOCKIMMUNE))
		return
	if(limited)
		if(world.time < lightning_stun_immunity)
			return
		lightning_stun_immunity = world.time + duration + WW2_LIGHTNING_STUN_IMMUNITY
	Paralyze(duration)
