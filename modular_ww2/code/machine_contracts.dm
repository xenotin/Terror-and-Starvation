// Contracts against the machines of robots.dm, at the Contract Ledger and in blockades.
// The machines carry guns, so there are never more than a few of them at a time, and the work pays far more.
// The PILLBOX and the BEAST are left out on purpose.

/datum/quest_faction
	/// The most of these that one contract sends at a time, or 0 for the usual limit.
	var/max_mobs = 0
	/// Multiplies what the contract pays.
	var/reward_mult = 1
	/// Contract type = how many waves come, one after the other. One for any not listed. Blockades have their own.
	var/list/contract_waves

/datum/quest_faction/machine
	id = QUEST_FACTION_MACHINE
	name_singular = "machine"
	name_plural = "machines"
	group_word = "column"
	progress_noun = "machines"
	faction_tag = "undead" // the machines' own, so nothing of theirs shoots each other
	can_blockade = TRUE
	category = FACTION_CAT_BEAST // for the wording of the writ
	allowed_quest_types = list(QUEST_KILL_EASY, QUEST_CLEAR_OUT, QUEST_RAID)
	max_mobs = MACHINE_CONTRACT_MAX
	reward_mult = MACHINE_CONTRACT_REWARD_MULT
	contract_waves = list(QUEST_CLEAR_OUT = 2, QUEST_RAID = 3)
	mob_types = list(
		/mob/living/simple_animal/hostile/rogue/robot/gunner = 40,
		/mob/living/simple_animal/hostile/rogue/robot/gunner/rifle = 30,
		/mob/living/simple_animal/hostile/rogue/robot/gunner/shotgun = 30,
	)

/// Every region has them, next to its own foes.
/datum/threat_region/New()
	. = ..()
	if(!length(faction_weights))
		return
	faction_weights[QUEST_FACTION_MACHINE] = 1
	balance_machine_weight(faction_weights)

/// Gives the machines their share against whichever other foes are in the list. Called again once foes that don't do this kind of contract are left out.
/proc/balance_machine_weight(list/weights)
	if(!weights[QUEST_FACTION_MACHINE])
		return
	var/others = 0
	for(var/id in weights)
		if(id != QUEST_FACTION_MACHINE)
			others += weights[id]
	if(others)
		weights[QUEST_FACTION_MACHINE] = max(1, round(others * MACHINE_CONTRACT_SHARE / (1 - MACHINE_CONTRACT_SHARE), 1))

/datum/quest/kill
	/// Waves still to come after the one being fought.
	var/waves_left = 0

/// Called once the contract's foe is known.
/datum/quest/kill/proc/set_contract_waves()
	waves_left = max(0, (faction?.contract_waves?[quest_type] || 1) - 1)

/// For the writ and the ledger, before the contract is taken.
/datum/quest/kill/proc/get_wave_text()
	return waves_left ? " [waves_left == 1 ? "One more wave follows" : "[waves_left] more waves follow"] the first." : ""

/datum/quest/kill/on_progress_update()
	if(complete || failed || !waves_left || progress_current < progress_required)
		return ..()
	waves_left--
	announce_to_bearer("<b>The first are broken, but more are coming.</b> [waves_left ? "This is not the last of them." : "These are the last."]")
	addtimer(CALLBACK(src, PROC_REF(send_next_wave)), 10 SECONDS)

/datum/quest/kill/proc/send_next_wave()
	if(complete || failed)
		return
	progress_current = 0
	var/obj/effect/landmark/quest_spawner/landmark = pending_landmark_ref?.resolve()
	if(!landmark || spawn_kill_mobs(landmark) <= 0) // nowhere for them to appear
		waves_left = 0
		mark_complete()
		return
	quest_scroll?.update_quest_text()
	pop_all_spawners()
