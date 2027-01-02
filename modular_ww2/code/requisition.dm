/**
 * The Crown's requisition machine, in the Royal Armory. Everything in it is free, but the more an order is worth,
 * the longer the machine refuses the next one. The idea is tgstation's departmental orders.
 * Orders come down under a balloon at /obj/effect/landmark/ww2_airdrop.
 */

/// One thing that can be requisitioned. Listed in the machine in the order they appear here.
/datum/ww2_requisition
	var/name
	/// Heading it is listed under.
	var/category
	/// How long before the machine takes another order.
	var/cooldown
	/// What the chest holds: type = how many.
	var/list/contents

/datum/ww2_requisition/ammo
	category = "Ammunition, by the chest"

/datum/ww2_requisition/ammo/pouches
	name = "Empty ammo pouches (5)"
	cooldown = 5 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo = 5)

/datum/ww2_requisition/ammo/pistol
	name = "9mm clips (5 boxes)"
	cooldown = 5 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/pistol_clip = 5)

/datum/ww2_requisition/ammo/luger
	name = "KRL magazines, 9mm (5 boxes)"
	cooldown = 5 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/luger = 5)

/datum/ww2_requisition/ammo/revolver
	name = "Revolver speedloaders, .44 (5 boxes)"
	cooldown = 5 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/magnum = 5)

/datum/ww2_requisition/ammo/rattlesnake
	name = "Rattlesnake rounds, .577 (5 boxes)"
	cooldown = 10 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/rattlesnake_handful = 5)

/datum/ww2_requisition/ammo/rifle
	name = "Rifle rounds, 7.62mmR (5 boxes)"
	cooldown = 10 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/rifle_handful = 5)

/datum/ww2_requisition/ammo/low_powder
	name = "Low powder rifle clips, 7.62 LP (5 boxes)"
	cooldown = 10 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/mondragon_clip = 5)

/datum/ww2_requisition/ammo/shotgun
	name = "Shotgun shells, 12 gauge (3 boxes of buckshot, 2 of slugs)"
	cooldown = 10 MINUTES
	contents = list(
		/obj/item/storage/belt/rogue/pouch/ammo/box/buckshot_handful = 3,
		/obj/item/storage/belt/rogue/pouch/ammo/box/shotgun_handful = 2,
	)

/datum/ww2_requisition/ammo/drums
	name = "Machine gun drums (3 boxes for the Redeemer, 2 for the Leonard)"
	cooldown = 20 MINUTES
	contents = list(
		/obj/item/storage/belt/rogue/pouch/ammo/box/dp47 = 3,
		/obj/item/storage/belt/rogue/pouch/ammo/box/lewis = 2,
	)

/datum/ww2_requisition/ammo/destroyer
	name = "Destroyer rounds, .50 (5 boxes)"
	cooldown = 25 MINUTES
	contents = list(/obj/item/storage/belt/rogue/pouch/ammo/box/amr = 5)

/datum/ww2_requisition/arms
	category = "Firearms"

/datum/ww2_requisition/arms/pistols
	name = "Spare pistols (3 Harlands, 6 clips)"
	cooldown = 10 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/pistol/harland = 3,
		/obj/item/ammo_box/modern/clip/pistol = 6,
	)

/datum/ww2_requisition/arms/rifles
	name = "Infantry rifles (3 Orders, 6 handfuls)"
	cooldown = 15 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = 3,
		/obj/item/ammo_box/modern/handful/rifle = 6,
	)

/datum/ww2_requisition/arms/shotguns
	name = "Shotguns (2 Heroes, 4 handfuls)"
	cooldown = 15 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = 2,
		/obj/item/ammo_box/modern/handful/shotgun/buckshot = 4,
	)

/datum/ww2_requisition/arms/submachine_gun
	name = "Submachine gun (1 Liberation, 4 clips)"
	cooldown = 20 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/pistol/commandant = 1,
		/obj/item/ammo_box/modern/clip/pistol = 4,
	)

/datum/ww2_requisition/arms/anti_materiel
	name = "Anti-materiel rifle (1 Patience, 1 box)"
	cooldown = 30 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/rifle/patience = 1,
		/obj/item/ammo_box/modern/carton/amr = 1,
	)

/datum/ww2_requisition/arms/machine_gun
	name = "Light machine gun (1 Redeemer, 2 drums)"
	cooldown = 40 MINUTES
	contents = list(
		/obj/item/gun/ballistic/modern/action/rifle/dp47 = 1,
		/obj/item/ammo_box/magazine/modern/dp47 = 2,
	)

/datum/ww2_requisition/fortifications
	category = "Fortifications"

/datum/ww2_requisition/fortifications/etool
	name = "Entrenching tool (1)"
	cooldown = 2 MINUTES
	contents = list(/obj/item/rogueweapon/shovel/small/etool = 1)

/datum/ww2_requisition/fortifications/sandbags
	name = "Sandbags (3)"
	cooldown = 2 MINUTES
	contents = list(/obj/item/sandbag = 3)

/datum/ww2_requisition/fortifications/barbed_wire
	name = "Barbed wire (3)"
	cooldown = 3 MINUTES
	contents = list(/obj/item/barbed_wire = 3)

/datum/ww2_requisition/fortifications/etool_crate
	name = "Crate of entrenching tools (5)"
	cooldown = 5 MINUTES
	contents = list(/obj/item/rogueweapon/shovel/small/etool = 5)

/datum/ww2_requisition/fortifications/sandbag_crate
	name = "Crate of sandbags (15)"
	cooldown = 8 MINUTES
	contents = list(/obj/item/sandbag = 15)

/datum/ww2_requisition/fortifications/barbed_wire_crate
	name = "Crate of barbed wire (10)"
	cooldown = 10 MINUTES
	contents = list(/obj/item/barbed_wire = 10)

// A chest holds 30 things at most if it is to be closed again.
/datum/ww2_requisition/fortifications/trench_crate
	name = "Trench crate (3 entrenching tools, 12 sandbags, 6 barbed wire)"
	cooldown = 15 MINUTES
	contents = list(
		/obj/item/rogueweapon/shovel/small/etool = 3,
		/obj/item/sandbag = 12,
		/obj/item/barbed_wire = 6,
	)

/obj/structure/closet/crate/chest/ww2_requisition
	name = "requisition chest"
	desc = "Stencilled with the Crown's seal and a balloon."

/obj/structure/roguemachine/ww2_requisition
	name = "REQUISITION"
	desc = "It speaks to the Crown's quartermasters, wherever they are. They send what it asks for, and then they need time to forgive it."
	icon = 'modular_ww2/icons/requisition.dmi'
	icon_state = "ammovend_r"
	density = TRUE
	blade_dulling = DULLING_BASH
	layer = BELOW_OBJ_LAYER
	/// Anyone carrying a key to this may order.
	lockid = "armory"
	/// world.time at which the next order is taken. Shared by every requisition machine.
	var/static/next_order = 0

/obj/structure/roguemachine/ww2_requisition/examine(mob/user)
	. = ..()
	if(next_order > world.time)
		. += span_info("It will take another order in [DisplayTimeText(next_order - world.time, 1)].")
	else
		. += span_info("It is ready for an order.")

/obj/structure/roguemachine/ww2_requisition/proc/has_armory_key(mob/user)
	for(var/obj/item/roguekey/key in user.GetAllContents())
		if(key.lockid == lockid || key.lockid == "lord")
			return TRUE
	return FALSE

/obj/structure/roguemachine/ww2_requisition/attack_hand(mob/living/user)
	. = ..()
	if(.)
		return
	if(!ishuman(user))
		return
	user.changeNext_move(CLICK_CD_INTENTCAP)
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)
	show_orders(user)

/obj/structure/roguemachine/ww2_requisition/proc/show_orders(mob/user)
	var/waiting = next_order > world.time
	var/list/page = list("<center>BY AUTHORITY OF THE CROWN<br>")
	page += waiting ? "Next order in [DisplayTimeText(next_order - world.time, 1)]." : "<b>READY</b>"
	page += " <a href='byond://?src=[REF(src)];refresh=1'>Refresh</a></center>"
	var/heading
	for(var/order_type in subtypesof(/datum/ww2_requisition))
		var/datum/ww2_requisition/order = new order_type
		if(!order.cooldown) // a shared parent
			continue
		if(order.category != heading)
			heading = order.category
			page += "<hr><b>[heading]</b><br>"
		var/wait = "[order.cooldown / (1 MINUTES)] minutes"
		page += waiting ? "[order.name]: [wait]<br>" : "<a href='byond://?src=[REF(src)];order=[order_type]'>[order.name]</a>: [wait]<br>"
	var/datum/browser/popup = new(user, "ww2_requisition", "REQUISITION", 520, 620)
	popup.set_content(page.Join())
	popup.open()

/obj/structure/roguemachine/ww2_requisition/Topic(href, href_list)
	. = ..()
	if(.)
		return
	if(!ishuman(usr) || !usr.canUseTopic(src, BE_CLOSE))
		return
	if(href_list["order"])
		place_order(usr, text2path(href_list["order"]))
	show_orders(usr)

/obj/structure/roguemachine/ww2_requisition/proc/place_order(mob/living/user, order_type)
	if(!ispath(order_type, /datum/ww2_requisition) || next_order > world.time)
		return
	if(!has_armory_key(user))
		say("No armory key. No authority.")
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return
	var/datum/ww2_requisition/order = new order_type
	if(!order.cooldown)
		return
	next_order = world.time + order.cooldown
	addtimer(CALLBACK(src, PROC_REF(announce_ready)), order.cooldown)

	var/obj/structure/closet/crate/chest/ww2_requisition/chest = new(src)
	for(var/supply_type in order.contents)
		for(var/i in 1 to order.contents[supply_type])
			new supply_type(chest)
	new /obj/effect/ww2_airdrop(get_drop_turf(), chest)

	say("[order.name]. Coming down.")
	playsound(loc, 'sound/misc/machinevomit.ogg', 100, TRUE, -1)
	log_game("[key_name(user)] requisitioned [order.name] at [AREACOORD(src)].")

/obj/structure/roguemachine/ww2_requisition/proc/announce_ready()
	if(next_order > world.time)
		return
	say("Requisition ready.")
	playsound(loc, 'sound/misc/beep.ogg', 100, FALSE, -1)

/// The nearest drop point, or a free tile beside it if an earlier chest is still in the way.
/obj/structure/roguemachine/ww2_requisition/proc/get_drop_turf()
	var/turf/centre
	for(var/obj/effect/landmark/ww2_airdrop/point in GLOB.landmarks_list)
		if(point.z == z && get_dist(src, point) <= 15 && (!centre || get_dist(src, point) < get_dist(src, centre)))
			centre = get_turf(point)
	if(!centre)
		centre = get_step(src, SOUTH)
	if(!centre.is_blocked_turf(TRUE))
		return centre
	for(var/turf/beside in orange(1, centre))
		if(!beside.is_blocked_turf(TRUE))
			return beside
	return centre

/// Where requisitions land.
/obj/effect/landmark/ww2_airdrop
	name = "requisition drop point"

/// Something coming down under a balloon. Adapted from tgstation's fulton extraction pack.
/obj/effect/ww2_airdrop
	name = "airdrop"
	anchored = TRUE
	density = FALSE
	var/atom/movable/cargo
	var/mutable_appearance/balloon

/obj/effect/ww2_airdrop/Initialize(mapload, atom/movable/new_cargo)
	. = ..()
	if(!new_cargo)
		return INITIALIZE_HINT_QDEL
	cargo = new_cargo
	appearance = cargo.appearance
	cargo.forceMove(src)
	layer = ABOVE_ALL_MOB_LAYER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	set_balloon("fulton_balloon")
	pixel_z = 1000
	playsound(loc, 'modular_ww2/sound/airdrop_falling.ogg', 50, TRUE, -3)
	animate(src, pixel_z = 10, time = 5 SECONDS)
	animate(pixel_z = 15, time = 1 SECONDS)
	animate(pixel_z = 10, time = 1 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(fold_balloon)), 7 SECONDS)

/obj/effect/ww2_airdrop/Destroy()
	cargo = null
	balloon = null
	return ..()

/obj/effect/ww2_airdrop/proc/set_balloon(state)
	if(balloon)
		cut_overlay(balloon)
	balloon = null
	if(!state)
		return
	balloon = mutable_appearance('modular_ww2/icons/fulton_balloon.dmi', state)
	balloon.pixel_z = 10
	add_overlay(balloon)

/obj/effect/ww2_airdrop/proc/fold_balloon()
	set_balloon("fulton_retract")
	playsound(loc, 'modular_ww2/sound/airdrop_landing.ogg', 50, TRUE, -3)
	addtimer(CALLBACK(src, PROC_REF(touch_down)), 0.4 SECONDS)

/obj/effect/ww2_airdrop/proc/touch_down()
	set_balloon(null)
	animate(src, pixel_z = 0, time = 0.5 SECONDS)
	addtimer(CALLBACK(src, PROC_REF(release)), 0.5 SECONDS)

/obj/effect/ww2_airdrop/proc/release()
	cargo?.forceMove(get_turf(src))
	qdel(src)
