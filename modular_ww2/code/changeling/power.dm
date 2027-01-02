/datum/action/changeling
	name = "Prototype Power"
	background_icon = CHANGELING_ACTION_ICON
	background_icon_state = "bg_changeling"
	button_icon = CHANGELING_ACTION_ICON
	/// The finer points, shown in the Cellular Emporium.
	var/helptext = ""
	var/chemical_cost = 0
	/// Price in genetic points, or one of the CHANGELING_POWER_ defines.
	var/dna_cost = CHANGELING_POWER_UNOBTAINABLE
	/// Shapes needed, stings included.
	var/req_dna = 0
	/// Absorptions needed.
	var/req_absorbs = 0
	/// The worst state we can use it in.
	var/req_stat = SOFT_CRIT
	/// Usable while we pretend to be dead.
	var/ignores_fakedeath = FALSE
	/// Usable by a rat or a headslug.
	var/any_form = FALSE
	var/disabled_by_fire = TRUE
	/// For powers that stay on.
	var/active = FALSE
	/// The chapter it is listed under: combat, stealth, utility or stings.
	var/category = "utility"

/// Runs whenever we get the power, and again in every new body.
/datum/action/changeling/proc/on_purchase(mob/user)
	Grant(user)

/datum/action/changeling/proc/get_changeling()
	RETURN_TYPE(/datum/antagonist/changeling)
	return target

/datum/action/changeling/Trigger(trigger_flags)
	. = ..()
	if(!. || !IS_CHANGELING(owner))
		return
	try_to_sting(owner)

/datum/action/changeling/proc/try_to_sting(mob/living/user, mob/living/victim)
	if(!can_sting(user, victim))
		return FALSE
	if(disabled_by_fire && user.on_fire)
		user.balloon_alert(user, "on fire!")
		return FALSE
	if(!sting_action(user, victim))
		return FALSE
	sting_feedback(user, victim)
	var/datum/antagonist/changeling/changeling = get_changeling()
	changeling?.adjust_chemicals(-chemical_cost)
	user.changeNext_move(CLICK_CD_MELEE)
	return TRUE

/// What the power does. Return TRUE to pay for it.
/datum/action/changeling/proc/sting_action(mob/living/user, mob/living/victim)
	return FALSE

/datum/action/changeling/proc/sting_feedback(mob/living/user, mob/living/victim)
	return

/datum/action/changeling/proc/can_sting(mob/living/user, mob/living/victim)
	if(QDELETED(user))
		return FALSE
	if(!any_form && !ishuman(user))
		user.balloon_alert(user, "wrong shape!")
		return FALSE
	var/datum/antagonist/changeling/changeling = get_changeling()
	if(!changeling)
		return FALSE
	if(changeling.parasite_burned && user.stat == DEAD) // see burn_parasite.dm
		user.balloon_alert(user, "we are ash!")
		return FALSE
	if(changeling.chem_charges < chemical_cost)
		user.balloon_alert(user, "needs [chemical_cost] chemicals!")
		return FALSE
	if(changeling.absorbed_count < req_dna)
		user.balloon_alert(user, "needs [req_dna] dna sample\s!")
		return FALSE
	if(changeling.true_absorbs < req_absorbs)
		user.balloon_alert(user, "needs [req_absorbs] absorption\s!")
		return FALSE
	if(HAS_TRAIT_FROM(user, TRAIT_DEATHCOMA, CHANGELING_TRAIT) && !ignores_fakedeath)
		user.balloon_alert(user, "playing dead!")
		return FALSE
	if(user.stat > req_stat)
		user.balloon_alert(user, "incapacitated!")
		return FALSE
	return TRUE

// ---------- The Cellular Emporium, laid out like a mage's grimoire

/datum/cellular_emporium
	var/datum/antagonist/changeling/changeling

/datum/cellular_emporium/New(datum/antagonist/changeling/new_changeling)
	. = ..()
	changeling = new_changeling

/datum/cellular_emporium/Destroy()
	SStgui.close_uis(src)
	changeling = null
	return ..()

/datum/cellular_emporium/ui_state(mob/user)
	return GLOB.always_state

/datum/cellular_emporium/ui_status(mob/user, datum/ui_state/state)
	if(!changeling?.owner || user.mind != changeling.owner)
		return UI_CLOSE
	return UI_INTERACTIVE

/datum/cellular_emporium/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "CellularEmporium", "Cellular Emporium")
		ui.open()

/datum/cellular_emporium/ui_static_data(mob/user)
	var/list/abilities = list()
	for(var/datum/action/changeling/power as anything in changeling.all_powers)
		if(initial(power.dna_cost) < 0)
			continue
		abilities += list(list(
			"path" = "[power]",
			"name" = initial(power.name),
			"desc" = initial(power.desc),
			"helptext" = initial(power.helptext),
			"icon_state" = initial(power.button_icon_state),
			"category" = initial(power.category),
			"cost" = initial(power.dna_cost),
			"chemicals" = initial(power.chemical_cost),
			"absorbs_required" = initial(power.req_absorbs),
			"dna_required" = initial(power.req_dna),
		))
	return list("abilities" = abilities, "icon" = "[CHANGELING_ACTION_ICON]")

/datum/cellular_emporium/ui_data(mob/user)
	var/list/owned = list()
	for(var/path in changeling.purchased_powers)
		owned += "[path]"
	return list(
		"owned" = owned,
		"points" = changeling.genetic_points,
		"max_points" = changeling.total_genetic_points,
		"absorb_count" = changeling.true_absorbs,
		"dna_count" = changeling.absorbed_count,
		"can_readapt" = changeling.can_respec,
	)

/datum/cellular_emporium/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	switch(action)
		if("evolve")
			changeling.purchase_power(text2path(params["path"]))
			return TRUE
		if("readapt")
			changeling.readapt()
			return TRUE

/datum/action/cellular_emporium
	name = "Cellular Emporium"
	desc = "Read what we could become, and spend our genetic points on it."
	background_icon = CHANGELING_ACTION_ICON
	background_icon_state = "bg_changeling"
	button_icon = CHANGELING_ACTION_ICON
	button_icon_state = "changelingsting"

/datum/action/cellular_emporium/Trigger(trigger_flags)
	. = ..()
	if(!.)
		return
	var/datum/cellular_emporium/emporium = target
	emporium.ui_interact(owner)
