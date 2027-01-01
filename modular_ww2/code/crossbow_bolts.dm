// Crossbow bolts get through more armor than other arrows, so that a crossbow still matters next to rifles, but always less than a 7.62mmR.
// Their damage is in code/game/objects/items/rogueweapons/ranged/ammo.dm. The siegebow's heavy bolts are a different type and keep the usual numbers.
// Tuning is in code/__DEFINES/ww2_firearms.dm.

/// Share of the damage that reaches the body, by how this projectile's penetration compares with the armor. Bullets don't use these. Read by run_armor_check().
/obj/projectile
	/// Penetration above the armor's rating.
	var/armor_pass_above = PEN_PASSTHROUGH_PROJ_MORE
	/// Penetration equal to it.
	var/armor_pass_equal = PEN_PASSTHROUGH_PROJ_EQUAL
	/// Penetration below it. 0 is stopped dead.
	var/armor_pass_below = 0

/obj/projectile/bullet/reusable/bolt
	armor_pass_above = WW2_BOLT_PASS_ABOVE
	armor_pass_equal = WW2_BOLT_PASS_EQUAL
	armor_pass_below = WW2_BOLT_PASS_BELOW

/// Out-penetrates everything but its own metal, where the ordinary share would beat a 7.62mmR.
/obj/projectile/bullet/reusable/bolt/blacksteel
	armor_pass_equal = WW2_BOLT_PASS_BLACKSTEEL

/// For practice.
/obj/projectile/bullet/reusable/bolt/blunt
	armor_pass_below = 0
