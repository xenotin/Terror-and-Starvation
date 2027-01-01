// Damocles, the blade built into the EXHUMATION suit. Sprite from tgstation's surplus energy sword, recolored red.

/datum/action/casket/toggled/damocles
	name = "Damocles"
	desc = "Draws the blade into your hand. It cannot be dropped or taken. Press again to put it away."
	button_icon_state = "damocles_button"
	hud_name = "DAMOCLES"
	var/obj/item/rogueweapon/sword/damocles/blade

/datum/action/casket/toggled/damocles/can_switch_on()
	if(isnull(casket.wearer.get_empty_held_indexes()) || !length(casket.wearer.get_empty_held_indexes()))
		to_chat(casket.wearer, span_warning("I need a free hand to draw Damocles."))
		return FALSE
	return TRUE

/datum/action/casket/toggled/damocles/on_activate(mob/living/carbon/human/wearer)
	blade = new(get_turf(wearer))
	if(!wearer.put_in_hands(blade))
		QDEL_NULL(blade)
		to_chat(wearer, span_warning("Damocles finds no hand to hold it."))
		addtimer(CALLBACK(src, PROC_REF(switch_off)), 0)
		return
	ADD_TRAIT(blade, TRAIT_NODROP, CASKET_TRAIT)
	RegisterSignal(blade, list(COMSIG_ITEM_DROPPED, COMSIG_PARENT_QDELETING), PROC_REF(on_blade_lost))
	playsound(wearer, 'modular_ww2/sound/casket/saberon.ogg', 50, TRUE)
	wearer.visible_message(span_danger("A red blade roars to life in [wearer]'s hand!"), span_notice("Damocles hums in my hand."))

/datum/action/casket/toggled/damocles/on_deactivate(mob/living/carbon/human/wearer)
	if(!blade)
		return
	UnregisterSignal(blade, list(COMSIG_ITEM_DROPPED, COMSIG_PARENT_QDELETING))
	QDEL_NULL(blade)
	if(wearer)
		playsound(wearer, 'modular_ww2/sound/casket/saberoff.ogg', 50, TRUE)
		wearer.visible_message(span_notice("The red blade in [wearer]'s hand dies away."), span_notice("Damocles falls silent."))

/// The arm holding it came off, or something deleted it.
/datum/action/casket/toggled/damocles/proc/on_blade_lost(datum/source)
	SIGNAL_HANDLER
	addtimer(CALLBACK(src, PROC_REF(switch_off)), 0)

/obj/item/rogueweapon/sword/damocles
	name = "Damocles"
	desc = "There's only room for one, on this Celestial Throne."
	icon = 'modular_ww2/icons/casket/casket.dmi'
	icon_state = "damocles"
	item_state = "damocles"
	lefthand_file = 'modular_ww2/icons/casket/damocles_left.dmi'
	righthand_file = 'modular_ww2/icons/casket/damocles_right.dmi'
	experimental_inhand = FALSE
	experimental_onhip = FALSE
	experimental_onback = FALSE
	sheathe_icon = null
	slot_flags = NONE
	force = 60
	force_wielded = 60
	throwforce = 0
	possible_item_intents = list(/datum/intent/sword/cut/damocles, /datum/intent/sword/chop/damocles, /datum/intent/sword/cut/damocles/cleave)
	gripped_intents = null
	special = null
	minstr = 0
	wdefense = 6
	resistance_flags = INDESTRUCTIBLE|FIRE_PROOF|ACID_PROOF
	max_blade_int = 1000
	max_integrity = 1000
	smeltresult = null
	anvilrepair = null
	sellprice = 0
	has_item_quality = FALSE
	pickup_sound = null
	equip_delay_self = 0
	unequip_delay_self = 0
	light_outer_range = 3
	light_power = 1
	light_color = "#ff3b30"

/obj/item/rogueweapon/sword/damocles/Initialize(mapload)
	. = ..()
	inhand_x_dimension = 64 // the parent assumes 32 for sprites like these
	inhand_y_dimension = 64

/// The blade is light, and never goes dull.
/obj/item/rogueweapon/sword/damocles/remove_bintegrity(amt as num, mob/user)
	return TRUE

/// Quick, and good against light armor.
/datum/intent/sword/cut/damocles
	name = "cut"
	damfactor = 1
	penfactor = PEN_MEDIUM
	hitsound = 'modular_ww2/sound/casket/blade1.ogg'

/// Slower, and goes through nearly anything.
/datum/intent/sword/chop/damocles
	name = "hack"
	icon_state = "inhack"
	attack_verb = list("hacks", "hews")
	damfactor = 1
	penfactor = PEN_BSTEEL
	hitsound = 'modular_ww2/sound/casket/blade1.ogg'

/// A wide arc that catches up to four more people.
/datum/intent/sword/cut/damocles/cleave
	name = "cleave"
	icon_state = "incleave"
	attack_verb = list("cleaves", "sweeps through")
	penfactor = PEN_LIGHT
	swingdelay = 8
	cleave = /datum/cleave_pattern/frontal_arc
