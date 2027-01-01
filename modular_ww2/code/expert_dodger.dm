// What Expert Dodger does against firearms. Dodging blades is Ratwood's own, in code/modules/mob/living/combat/dodge.dm.
// Like there, it only works in light armor or none: see check_dodge_skill(). Tuning is in code/__DEFINES/ww2_firearms.dm.

#define MOVESPEED_ID_EXPERT_DODGER "EXPERT_DODGER"

/mob/living/carbon/human/Initialize(mapload)
	. = ..()
	RegisterSignal(src, list(SIGNAL_ADDTRAIT(TRAIT_DODGEEXPERT), SIGNAL_REMOVETRAIT(TRAIT_DODGEEXPERT)), PROC_REF(on_dodge_trait_change))
	queue_dodger_speed_update()

/mob/living/carbon/human/proc/on_dodge_trait_change(datum/source)
	SIGNAL_HANDLER
	queue_dodger_speed_update()

/mob/living/carbon/human/update_equipment_speed_mods()
	. = ..()
	queue_dodger_speed_update()

/// A moment later, because armor being taken off still counts as worn while this is called.
/mob/living/carbon/human/proc/queue_dodger_speed_update()
	if(HAS_TRAIT(src, TRAIT_DODGEEXPERT) || has_movespeed_modifier(MOVESPEED_ID_EXPERT_DODGER))
		addtimer(CALLBACK(src, PROC_REF(update_dodger_speed)), 1, TIMER_UNIQUE)

/mob/living/carbon/human/proc/update_dodger_speed()
	if(QDELETED(src))
		return
	if(check_dodge_skill())
		add_movespeed_modifier(MOVESPEED_ID_EXPERT_DODGER, TRUE, 100, override = TRUE, multiplicative_slowdown = -WW2_DODGER_SPEED)
	else
		remove_movespeed_modifier(MOVESPEED_ID_EXPERT_DODGER)

/// Percent chance for a gunshot to miss them.
/mob/living/carbon/human/proc/get_bullet_dodge_chance()
	if(stat != CONSCIOUS || !(mobility_flags & MOBILITY_STAND) || !(mobility_flags & MOBILITY_MOVE) || buckled || pulledby || restrained())
		return 0
	if(!check_dodge_skill())
		return 0
	return clamp(WW2_DODGER_MISS_CHANCE + (STASPD - 10) * WW2_DODGER_MISS_PER_SPEED, WW2_DODGER_MISS_CHANCE, WW2_DODGER_MISS_MAX)

/mob/living/carbon/human/bullet_act(obj/projectile/P, def_zone = BODY_ZONE_CHEST)
	var/is_gunshot = istype(P, /obj/projectile/bullet/modern) || istype(P, /obj/projectile/bullet/firearm) // not arrows, bolts or spells
	if(!is_gunshot || P.unstoppable || P.firer == src || !prob(get_bullet_dodge_chance()))
		return ..()
	if(!mob_timers["bullet_dodge"] || world.time > mob_timers["bullet_dodge"] + 5) // once for a load of buckshot
		mob_timers["bullet_dodge"] = world.time
		playsound(src, pick(WW2_SOUND_NEAR_MISS), 70, TRUE)
		visible_message(span_warning("[src] twists out of the way, and the shot misses!"), span_notice("I twist out of the way, and the shot misses!"))
	return BULLET_ACT_FORCE_PIERCE // it flies on

#undef MOVESPEED_ID_EXPERT_DODGER
