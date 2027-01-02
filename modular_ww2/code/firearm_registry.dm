// Firearms are sold at the public SILVERFACE, and the Crown keeps a list of who bought which.
// They are paid for from the buyer's own nervelock account, never with coins. The steward reads the list at the nerve master.

/// Every firearm the SILVERFACE has sold this round, oldest first. Each is a list of time, name, firearm and serial.
GLOBAL_LIST_EMPTY(ww2_firearm_registry)

/datum/supply_pack
	/// Paid for from the buyer's bank account, and never marked up by a public vendor.
	var/paid_from_account = FALSE

/datum/supply_pack/rogue/ww2_firearms
	paid_from_account = TRUE

/// What this vendor adds to a pack's price, as a share of it. Firearms cost the same here as they did at the GOLDFACE.
/obj/structure/roguemachine/goldface/proc/get_pack_fee(datum/supply_pack/pack)
	return pack.paid_from_account ? 0 : get_effective_fee()

/// Takes the price out of the buyer's nervelock account. Says why and returns FALSE if it can't.
/obj/structure/roguemachine/goldface/proc/charge_account(mob/living/carbon/human/buyer, datum/supply_pack/pack, cost)
	if(!SStreasury.has_account(buyer))
		say("No account, no firearm. Open one at a nervelock first.")
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return FALSE
	var/datum/fund/account = SStreasury.get_account(buyer)
	if(account.balance < cost)
		say("That costs [cost] mammon. Your account holds [round(account.balance)].")
		playsound(loc, 'sound/misc/machineno.ogg', 100, FALSE, -1)
		return FALSE
	return SStreasury.burn(account, cost, "[pack.name] ([name])")

/// Enters a sold firearm in the Crown's ledger, under the buyer's real name whatever face they wear.
/obj/structure/roguemachine/goldface/proc/register_firearm(obj/item/gun/ballistic/firearm, mob/living/carbon/human/buyer)
	if(!istype(firearm) || !firearm.crown_serial)
		return
	GLOB.ww2_firearm_registry += list(list(
		"time" = station_time_timestamp("hh:mm"),
		"name" = buyer.real_name,
		"firearm" = firearm.name,
		"serial" = firearm.crown_serial,
	))
	log_game("[key_name(buyer)] bought [firearm.name], serial [firearm.crown_serial], at [name].")
	to_chat(buyer, span_notice("The [name] enters my name beside No. <b>[firearm.crown_serial]</b> in the Crown's ledger."))

/// The FIREARM SERIALS page of the nerve master, newest first.
/obj/structure/roguemachine/steward/proc/get_firearm_serials_page()
	var/sold = length(GLOB.ww2_firearm_registry)
	. = "<center>FIREARM SERIALS<BR>--------------<BR>Sold by the SILVERFACE: [sold]</center><BR>"
	if(!sold)
		. += "<center>No firearm has been sold.</center>"
		return
	. += "<table width='100%'><tr><th align='left'>Time</th><th align='left'>Name</th><th align='left'>Firearm</th><th align='left'>Serial No.</th></tr>"
	for(var/i in sold to 1 step -1)
		var/list/sale = GLOB.ww2_firearm_registry[i]
		. += "<tr><td>[sale["time"]]</td><td>[sale["name"]]</td><td>[sale["firearm"]]</td><td><b>[sale["serial"]]</b></td></tr>"
	. += "</table>"
