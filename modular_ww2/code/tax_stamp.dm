// The Crown Tax Stamp on firearms and ammunition.
// The SILVERFACE sells firearms and the GOLDFACE ammunition, both stamped, for 35% more. That 35% goes to the Crown in place of the import tariff, and cannot be dodged.
// The BRASSFACE sells them unstamped, for 10% more and no tax at all. Anyone who examines one can tell.
// Guns people arrive with are stamped, old black powder ones included, except those of GLOB.ww2_unstamped_jobs and ww2_unstamped_classes in role_arms.dm. The bandits' hoard never is.

/// What the Crown takes at the GOLDFACE and SILVERFACE, as a share of the usual price.
#define WW2_CROWN_STAMP_DUTY 0.35
/// What the BRASSFACE adds to the usual price.
#define WW2_BRASSFACE_MARKUP 0.1

/datum/supply_pack
	/// Firearms and ammunition that the Crown Tax Stamp applies to.
	var/needs_crown_stamp = FALSE

/datum/supply_pack/rogue/ww2_firearms
	needs_crown_stamp = TRUE

/datum/supply_pack/rogue/ww2_ammunition
	needs_crown_stamp = TRUE

/datum/supply_pack/proc/get_crown_stamp_duty()
	return round(cost * WW2_CROWN_STAMP_DUTY, 1)

/datum/supply_pack/proc/get_unstamped_price()
	return round(cost * (1 + WW2_BRASSFACE_MARKUP), 1)

/// Marks something as sold with or without the stamp. Does nothing for anything but firearms and ammunition.
/obj/item/proc/set_crown_stamp(stamped)
	return

// On the parent so the old black powder guns can carry it too. Bows and the like never get one.
/obj/item/gun/ballistic
	/// TRUE if it was sold with the Crown's stamp, FALSE if it was sold without, null if it never went through a shop.
	var/crown_stamped
	var/crown_serial

/obj/item/gun/ballistic/set_crown_stamp(stamped)
	crown_stamped = stamped
	if(stamped)
		crown_serial = "[pick("A", "C", "K", "R", "V", "X")][pick("B", "D", "G", "M", "T", "Z")]-[rand(10000, 99999)]-[pick("I", "II", "III", "IV", "V")]"
	if(!internal_magazine)
		magazine?.set_crown_stamp(stamped)

/obj/item/gun/ballistic/examine(mob/user)
	. = ..()
	if(isnull(crown_stamped))
		return
	if(crown_stamped)
		. += span_info("<b>CROWN SERIAL No. [crown_serial]</b><br>The royal seal is struck deep into the receiver. Proofed, taxed, and entered in the Crown's ledger.")
	else
		. += span_red("<b>NO CROWN SERIAL NUMBER.</b><br>Where the royal seal belongs there is only raw, filed steel. No stamp. No ledger. As far as the Crown knows, this weapon does not exist.")

/obj/item/ammo_box
	/// See crown_stamped on the firearms.
	var/crown_stamped

/obj/item/ammo_box/set_crown_stamp(stamped)
	crown_stamped = stamped

/obj/item/ammo_box/examine(mob/user)
	. = ..()
	if(isnull(crown_stamped))
		return
	if(crown_stamped)
		. += span_info("The Crown's seal is pressed into the base of every round. Duty paid.")
	else
		. += span_red("The base of every round has been ground smooth. No Crown seal, no duty paid.")

#undef WW2_CROWN_STAMP_DUTY
#undef WW2_BRASSFACE_MARKUP
