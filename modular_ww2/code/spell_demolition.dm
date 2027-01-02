// Attack spells bring down walls, doors and whatever else stands in the way, more so the higher their tier.
// The tier goes by what the spell costs and how long it takes to come back, since spell_tier is left at 1 on many big ones.
// Like the damage in spellpower.dm this is for spells cast by players. Creatures do to buildings what they always did.

/datum/action/cooldown/spell
	/// Damage to every wall and structure this hits, on top of what it does anyway. A volley shares it. 0 for spells that break nothing.
	var/wreck_damage = 0

/obj/projectile
	/// Damage to the wall or structure this hits, on top of its own. Set when a player casts it.
	var/wreck_damage = 0
	/// The same for everything around, for projectiles that explode.
	var/wreck_splash = 0

/// This spell's damage to buildings, to everything on a tile.
/datum/action/cooldown/spell/proc/wreck(turf/target, mob/caster = owner, share = 1)
	spell_wreck(target, wreck_damage * share, caster, "with [name]")

/// How much of it one projectile carries.
/datum/action/cooldown/spell/projectile/proc/get_projectile_wreck(obj/projectile/bolt)
	if(istype(bolt, /obj/projectile/magic/soulshot)) // also a mode of Magister's Dart
		return max(wreck_damage, WW2_WRECK_MAJOR)
	if(projectiles_per_fire > 1)
		return round(wreck_damage / projectiles_per_fire)
	if(bolt.mage_damage && bolt.mage_damage < WW2_SPELL_DAMAGE_ARC) // one of several fired in a stream
		return round(wreck_damage * bolt.mage_damage / WW2_SPELL_DAMAGE)
	return wreck_damage

/// Damages the wall on a tile, and every structure on it. Floors are left alone, so nobody falls through one.
/proc/spell_wreck(turf/target, amount, mob/caster, cause)
	if(!isturf(target) || amount <= 0 || !ismob(caster) || !caster.client)
		return
	if(istype(target, /turf/closed/wall) || istype(target, /turf/closed/mineral))
		target.take_damage(amount, BRUTE, "blunt")
	for(var/obj/structure/thing in target)
		thing.spell_wreck_structure(amount, caster, cause)

/obj/structure/proc/spell_wreck_structure(amount, mob/caster, cause)
	if(!QDELETED(src))
		take_damage_from(caster, amount, BRUTE, "blunt", FALSE, cause)

// The town can't replace its machines.
/obj/structure/roguemachine/spell_wreck_structure(amount, mob/caster, cause)
	return

// Meant to hold. Spells still wear it down by their ordinary damage.
/obj/structure/arrow_ward/spell_wreck_structure(amount, mob/caster, cause)
	return

// Only the cover at the edge of a tree, and far too many of them.
/obj/structure/flora/newbranch/spell_wreck_structure(amount, mob/caster, cause)
	return

// --- Light: quick bolts ---

/datum/action/cooldown/spell/projectile/spitfire
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/ultio
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/frost_bolt
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/arc_bolt
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/gravel_blast
	wreck_damage = WW2_WRECK_LIGHT * 2 // stone is made for it

/datum/action/cooldown/spell/projectile/arcyne_lance
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/greater_arcyne_bolt
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/basic_offensive
	wreck_damage = WW2_WRECK_LIGHT

/datum/action/cooldown/spell/projectile/arcyne_volley
	wreck_damage = WW2_WRECK_LIGHT

// --- Major ---

/datum/action/cooldown/spell/telegraphed_strike/dragons_breath
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/telegraphed_strike/kinetic_burst
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/ferramancy_strike
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/projectile/stygian_efflorescence
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/projectile/soulshot
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/arcyne_burst
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/crush
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/gravity
	wreck_damage = WW2_WRECK_MAJOR

/datum/action/cooldown/spell/tumult
	wreck_damage = WW2_WRECK_MAJOR

// --- Heavy ---

/datum/action/cooldown/spell/projectile/fireball
	wreck_damage = WW2_WRECK_HEAVY

/obj/projectile/magic/aoe/fireball/rogue
	wreck_splash = 300

/obj/projectile/magic/aoe/fireball/rogue/artillery
	wreck_splash = WW2_WRECK_HEAVY

/datum/action/cooldown/spell/projectile/rimecast
	wreck_damage = WW2_WRECK_HEAVY

/datum/action/cooldown/spell/projectile/lightning_bolt
	wreck_damage = WW2_WRECK_HEAVY

/datum/action/cooldown/spell/fulmination
	wreck_damage = WW2_WRECK_HEAVY

/datum/action/cooldown/spell/void_beam
	wreck_damage = WW2_WRECK_HEAVY

/datum/action/cooldown/spell/menhir
	wreck_damage = WW2_WRECK_HEAVY * 2 // stone is made for it

// --- Ultimate ---

/datum/action/cooldown/spell/greater_thunderstrike
	wreck_damage = WW2_WRECK_ULTIMATE

/datum/action/cooldown/spell/mass_crush
	wreck_damage = WW2_WRECK_ULTIMATE

/datum/action/cooldown/spell/meteor_strike // Meteor Storm
	wreck_damage = WW2_WRECK_ULTIMATE // each boulder, and a third of it next to where it lands

/datum/action/cooldown/spell/blade_dance
	wreck_damage = WW2_WRECK_ULTIMATE / 10 // every second for ten seconds

/datum/action/cooldown/spell/projectile/arcyne_barrage
	wreck_damage = WW2_WRECK_ULTIMATE / 25 // each of 25 bolts
