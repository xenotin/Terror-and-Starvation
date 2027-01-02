// Mage attack spells hit as hard as a 7.62mmR round, and armor takes the same share off them that it takes off one.
// Only spells cast by players count: creatures keep their old damage, and any armor with a fire or blunt rating still stops them.

/obj/projectile
	/// Damage when a player casts this from a mage spell, or 0 for anything else. Such a hit meets armor like a rifle round.
	var/mage_damage = 0

/// A mage's bolt in the hands of a player.
/obj/projectile/proc/has_spell_power()
	if(!mage_damage || nodamage || damage <= 0)
		return FALSE
	var/mob/caster = firer
	return ismob(caster) && !!caster.client

/// Stands in for a spell while armor is checked. It is never fired.
/obj/projectile/bullet/modern/spell
	name = "spell"
	damage = WW2_SPELL_DAMAGE
	piercing = WW2_SPELL_PIERCING
	armor_penetration = WW2_PEN_A762
	light_outer_range = 0
	full_power = TRUE

/// Takes a share off instead of a flat number, so a volley of small bolts is not worse than one big one.
/obj/projectile/bullet/modern/spell/get_blocked_damage(rating)
	var/softening = struck_softening
	struck_softening = 0
	struck_steel = FALSE
	. = damage * min(1, max(0, rating - piercing) / WW2_SPELL_DAMAGE)
	if(softening && . < damage) // it got through, into the padding underneath
		. += (damage - .) * softening

/// How much of a spell's damage the armor over this zone stops. Wears the armor down like a rifle round does.
/mob/living/proc/run_spell_armor_check(def_zone, spell_damage)
	var/static/obj/projectile/bullet/modern/spell/stand_in
	if(QDELETED(stand_in))
		stand_in = new
	stand_in.damage = spell_damage
	stand_in.struck_softening = 0
	return run_armor_check(def_zone, "piercing", damage = spell_damage, used_weapon = stand_in)

// --- Pyromancy ---

/obj/projectile/magic/spitfire
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/spitfire/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/aoe/fireball/rogue
	mage_damage = WW2_SPELL_DAMAGE

// --- Cryomancy ---

/obj/projectile/magic/frost_shard
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/frost_shard/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/frostbolt
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/frostbolt/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/ice_lance
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/ice_burst
	mage_damage = WW2_SPELL_DAMAGE

// --- Fulgurmancy ---

/obj/projectile/magic/arc_bolt
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/arc_bolt/single/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/lightning
	mage_damage = WW2_SPELL_DAMAGE

// --- Geomancy ---

/obj/projectile/magic/gravel_blast
	mage_damage = WW2_SPELL_DAMAGE // the first stone to hit someone. The rest of the volley does reduced_damage.

/obj/projectile/magic/gravel_blast/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/boulder
	mage_damage = WW2_SPELL_DAMAGE

// --- Kinesis and telomancy ---

/obj/projectile/magic/soulshot
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/greater_arcyne_bolt
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/greater_arcyne_bolt/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/magic/greater_arcyne_bolt/flurry
	mage_damage = 23 // fired four at a time

/obj/projectile/magic/seeker_orb/greater
	mage_damage = 18 // fired five at a time

/obj/projectile/magic/arcyne_barrage_bolt
	mage_damage = 45 // fired five at a time, every two seconds for ten seconds

// --- Ferramancy ---

/obj/projectile/magic/arcyne_lance
	mage_damage = WW2_SPELL_DAMAGE

/obj/projectile/magic/arcyne_lance/arc
	mage_damage = WW2_SPELL_DAMAGE_ARC

/obj/projectile/energy/stygian
	mage_damage = WW2_SPELL_DAMAGE // the first shard to hit someone. The rest of the volley does reduced_damage.

/obj/projectile/energy/airblade
	mage_damage = WW2_SPELL_DAMAGE
