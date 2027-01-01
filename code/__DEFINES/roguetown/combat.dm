/* COMBAT DEFINES for NON ARMOR VALUES */

#define BASE_PARRY_STAMINA_DRAIN 5 // Unmodified stamina drain for parry, now a var instead of setting on simplemobs
#define BAD_GUARD_FATIGUE_DRAIN 20 //Percentage of your green bar lost on letting a guard expire.
#define EXPOSED_INTEG_MOD 2.5
#define VULN_INTEG_MOD 1.5
#define BAIT_RCLICK_CD 20 SECONDS
#define BIND_CD 15 SECONDS
#define BASE_RCLICK_CD 30 SECONDS
#define FEINT_RCLICK_CD 20 SECONDS

#define BIND_HAND_L 1
#define BIND_HAND_R 2
#define BIND_FOOT_L 3
#define BIND_FOOT_R 4
#define BIND_HEAD 5
#define BIND_TORSO 6
#define BIND_NECK 7

/* SWIFT BALANCE DEFINES */
#define SWIFTCAP_CHEST 10
#define SWIFTCAP_LIMBS 25
#define SWIFTCAP_PRECISE 45
#define STAM_DRAIN_PER_STR_DIFF_HEAVY_BAL -2

/*
Medical defines
*/
#define ARTERY_LIMB_BLEEDRATE 20	//This is used as a reference point for dynamic wounds, so it's better off as a define.
#define CONSTITUTION_BLEEDRATE_MOD 0.05	//How much slower we'll be bleeding for every CON point. 0.1 = 10% slower.
#define CONSTITUTION_BLEEDRATE_CAP 20	//The CON value up to which we get a bleedrate reduction.

/*
Misc. Category. Spin it out if needed
*/
#define CRIT_DISMEMBER_DAMAGE_THRESHOLD 0.9 // 90% damage threshold for dismemberment / crit
#define MELEE_LIMB_DISMEMBER_THRESHOLD 0.5 // Melee cuts and chops can sever arms and legs past this much damage. The chest keeps the threshold above
#define MELEE_DECAPITATION_THRESHOLD 0.75 // Same, for taking a head off at the neck
#define MELEE_ARMOR_WEAR_MULT 1.3 // How much faster held and thrown weapons wear armor down. Projectiles are not affected
#define MELEE_FORCE_BONUS 15 // Added to the force of every melee weapon. Not to shields, or anything with less than 10 force such as training weapons and folded knives
// Share of a held or thrown weapon's damage that is felt through armor it can't pierce
#define MELEE_BLOCKED_PASSTHROUGH 0.3 // Blades and points. Halved if the armor is two tiers too strong, none past that. Halved again by plate, which stops swords outright
#define MELEE_DEEP_WOUND_MULT 1 // Percent chance, per point of damage that gets past armor, of a player's melee hit causing a critical wound outright. Bullets use WW2_CRITICAL_CHANCE_MULT. 0 turns it off
#define MELEE_DEEP_WOUND_MIN_DAMAGE 10 // Hits weaker than this can't, so sparring weapons stay safe
#define MELEE_BLUNT_PASSTHROUGH 0.6 // Maces and the like. Padding softens this, metal alone does little

/*
	Critical Resistance Defines
*/
// Normal classes are guaranteed 3 resists, NPC 2, noblood / revenant 1
#define CRIT_RESISTANCE_STACKS_PLAYER 3
#define CRIT_RESISTANCE_STACKS_NPC 2
#define CRIT_RESISTANCE_STACKS_OP 1 // Noblood / Revenant etc.
#define CRIT_RESISTANCE_EFFECTIVE_BLEEDRATE 0.8 // How much CR reduce bleedrate by. Inverse values are higher. Was 0.5, now 0.8.
#define CRIT_RESISTANCE_TIMER_CD 30 SECONDS // Cooldown between guaranteed CR procs. DOES NOT APPLY TO DISMEMBERMENT.

#define PROJ_PARRY_TIMER	0.65 SECONDS	//The time after an attack (swinging in the air counts) when a thrown item would be deflected at a higher chance.

//Visible message presets.
#define VISMSG_ARMOR_BLOCKED " <span class='armoralert'>Armor stops the damage.</span>"
#define VISMSG_ARMOR_INT_STAGEONE "<span class='armoralert'><i> Dented.</i></span>"
#define VISMSG_ARMOR_INT_STAGETWO "<span class='armoralert'> Damaged.</span>"
#define VISMSG_ARMOR_INT_STAGETHREE "<span class='armoralert'><b> Crumbling!</b></span>"
