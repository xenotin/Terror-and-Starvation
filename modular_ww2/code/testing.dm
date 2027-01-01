
/// Admin-spawned chest holding every ported firearm, every kind of ammunition, and the grenades.
/obj/structure/closet/crate/chest/ww2_test
	name = "firearms test chest"

/obj/structure/closet/crate/chest/ww2_test/Initialize(mapload)
	. = ..()
	for(var/path in subtypesof(/obj/item/gun/ballistic/modern))
		if(length(subtypesof(path))) // skip the shared parents
			continue
		new path(src)
	for(var/path in subtypesof(/obj/item/ammo_box/modern) + subtypesof(/obj/item/ammo_box/magazine/modern))
		if(path in list(/obj/item/ammo_box/modern/clip, /obj/item/ammo_box/modern/handful, /obj/item/ammo_box/modern/speedloader, /obj/item/ammo_box/modern/carton))
			continue
		new path(src)
	for(var/path in list(/obj/item/ww2_grenade/frag, /obj/item/ww2_grenade/gas, /obj/item/ww2_grenade/gas/smoke, /obj/item/bomb/ww2/molotov, /obj/item/bomb/ww2/dynamite, /obj/item/bomb/ww2/satchel))
		new path(src)
		new path(src)
	new /obj/item/flint(src) // to light the last three
	new /obj/item/storage/belt/rogue/pouch/ammo(src)
	for(var/path in typesof(/obj/item/storage/belt/rogue/leather/ammo) + subtypesof(/obj/item/clothing/mask/rogue/gasmask))
		new path(src)
