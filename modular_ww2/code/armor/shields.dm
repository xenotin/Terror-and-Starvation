// Shields against modern bullets. The chance to catch one is the shield's ballistic rating minus the bullet's piercing.
// Arrows, bolts and thrown weapons still use "coverage".

/obj/item/rogueweapon/shield
	/// Percent chance to block a bullet that has no armor penetration. Wood and leather stay at 0.
	var/ballistic_rating = 0

/obj/item/rogueweapon/shield/proc/get_bullet_block_chance(obj/projectile/bullet/modern/bullet)
	return bullet.unstoppable ? 0 : max(0, ballistic_rating - bullet.piercing)

/obj/item/rogueweapon/shield/proc/get_ballistic_dots()
	return colorgrade_rating("BALLISTIC", ww2_ballistic_tier(ballistic_rating), elaborate = TRUE)

/// Chance to block each round, for the inspection tooltip.
/obj/item/rogueweapon/shield/proc/get_ballistic_details()
	if(!ballistic_rating)
		return "Bullets go straight through."
	var/list/parts = list()
	for(var/obj/projectile/bullet/modern/bullet as anything in subtypesof(/obj/projectile/bullet/modern))
		var/caliber_name = initial(bullet.caliber_name)
		if(caliber_name)
			parts += "[caliber_name]: <b>[initial(bullet.unstoppable) ? 0 : round(max(0, ballistic_rating - initial(bullet.piercing)), 1)]%</b>"
	return "<b>CHANCE TO BLOCK</b><br>[parts.Join("<br>")]"

/obj/item/rogueweapon/shield/tower
	ballistic_rating = 40 // iron-reinforced

/obj/item/rogueweapon/shield/tower/zyb
	ballistic_rating = 20 // half wood

/obj/item/rogueweapon/shield/tower/spidershield
	ballistic_rating = 20

/obj/item/rogueweapon/shield/tower/holysee
	ballistic_rating = 60

/obj/item/rogueweapon/shield/tower/metal
	ballistic_rating = 60 // steel, and the silver, gold and ancient shields below it

/obj/item/rogueweapon/shield/tower/metal/ancient/decrepit
	ballistic_rating = 40

/obj/item/rogueweapon/shield/tower/metal/blacksteel
	ballistic_rating = 90

/obj/item/rogueweapon/shield/tower/metal/zizo
	ballistic_rating = 90

/obj/item/rogueweapon/shield/iron
	ballistic_rating = 40 // iron and brass

/obj/item/rogueweapon/shield/iron/graggar
	ballistic_rating = 90

/obj/item/rogueweapon/shield/bronze
	ballistic_rating = 40

/obj/item/rogueweapon/shield/gilbranze
	ballistic_rating = 60

/obj/item/rogueweapon/shield/gilbranze/decrepit
	ballistic_rating = 40

/obj/item/rogueweapon/shield/gilbranze/great/decrepit
	ballistic_rating = 40

/obj/item/rogueweapon/shield/arcyne_aegis
	ballistic_rating = 40 // conjured

/obj/item/rogueweapon/shield/buckler
	ballistic_rating = 30 // bucklers are half as good as a full shield of the same metal

/obj/item/rogueweapon/shield/buckler/ancient/decrepit
	ballistic_rating = 20

/obj/item/rogueweapon/shield/capbuckler
	ballistic_rating = 45 // blacksteel
