// From Ratwood-Keep (https://github.com/Rotwood-Vale/Ratwood-Keep), AGPL-3.0. Adapted where this codebase differs, see modular_ww2/README.md.

#define TRAIT_DELUSION "Zizo's Curse"

/// Whoever sees a wonder shares the maniac's hallucinations. In Ratwood-Keep this was Zizo's curse, which now does something else.
/datum/curse/delusion
	name = "Zizo's Curse"
	description = "I can no longer distinguish reality from delusion."
	trait = TRAIT_DELUSION
	var/atom/movable/screen/fullscreen/maniac/hallucinations

/datum/curse/delusion/on_gain(mob/living/carbon/human/owner, curse_resist = FALSE)
	. = ..()
	hallucinations = owner.overlay_fullscreen("maniac", /atom/movable/screen/fullscreen/maniac)

/datum/curse/delusion/on_loss(mob/living/carbon/human/owner, curse_resist = FALSE)
	. = ..()
	owner.clear_fullscreen("maniac")
	hallucinations = null

/datum/curse/delusion/on_life(mob/living/carbon/human/owner)
	. = ..()
	if(!owner.client || owner.stat == DEAD)
		return
	handle_maniac_visions(owner, hallucinations)
	handle_maniac_hallucinations(owner)
	handle_maniac_floors(owner)
	handle_maniac_walls(owner)

#undef TRAIT_DELUSION

/datum/objective/maniac
	name = "WAKE UP"
	explanation_text = "FOLLOWING my HEART shall be the WHOLE of the law."
	flavor = "Dream"

/atom/movable/screen/fullscreen/maniac
	icon = 'icons/roguetown/maniac/fullscreen.dmi'
	icon_state = "hall0"
	alpha = 0
	/// Highest numbered hallucination in the icon, which starts at hall1
	var/hall_amount = 10

/atom/movable/screen/fullscreen/maniac/proc/jumpscare(mob/living/scared, silent = FALSE, fade_in = 0.2 SECONDS, duration = 0.5 SECONDS, fade_out = 1 SECONDS)
	if(!silent)
		var/static/list/spookies = list(
			'sound/villain/hall_appear1.ogg',
			'sound/villain/hall_appear2.ogg',
			'sound/villain/hall_appear3.ogg',
		)
		scared.playsound_local(scared, pick(spookies), vol = 100, vary = FALSE)
	icon_state = "hall[rand(1, hall_amount)]"
	animate(src, alpha = 255, time = fade_in, easing = BOUNCE_EASING | EASE_IN | EASE_OUT)
	animate(time = duration, easing = BOUNCE_EASING | EASE_IN | EASE_OUT)
	animate(alpha = 0, time = fade_out, easing = LINEAR_EASING)

/// Praying the sum of the four keys wakes the maniac up. Called from the pray emote. Returns TRUE if it did.
/datum/antagonist/maniac/proc/hear_sum(prayer)
	if(triumphed || text2num(prayer) != sum_keys)
		return FALSE
	INVOKE_ASYNC(src, PROC_REF(wake_up))
	return TRUE
