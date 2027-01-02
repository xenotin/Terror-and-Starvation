// Tuning and sounds for the firearms in modular_ww2.

// Penetration against objects and structures, on Ratwood's PEN_NONE to PEN_BSTEEL tiers (see armor_defines.dm).
// Temperance used 0-100 percentages, which must never be copied here: any value over 4 ignores all armor.
// Worn armor uses each bullet's "piercing" value instead, see bullets.dm.

/// Firearms skill of roles not listed in modular_ww2/code/role_arms.dm.
#define WW2_DEFAULT_FIREARMS SKILL_LEVEL_NOVICE
#define WW2_PEN_A22LR PEN_MEDIUM // .22 LR
#define WW2_PEN_A9MM PEN_HEAVY // 9mm
#define WW2_PEN_A45ACP PEN_HEAVY // .45 ACP
#define WW2_PEN_A380 PEN_HEAVY // .380 ACP
#define WW2_PEN_A30 PEN_HEAVY // .30 light
#define WW2_PEN_A44 PEN_HEAVY // .44
#define WW2_PEN_A45LC PEN_HEAVY // .45 Long Colt
#define WW2_PEN_A762LP PEN_BSTEEL // 7.62mm low powder
#define WW2_PEN_A762 PEN_BSTEEL // 7.62mmR
#define WW2_PEN_A577 PEN_BSTEEL // .577
#define WW2_PEN_A50 PEN_BSTEEL // .50
#define WW2_PEN_SHOTGUN_SLUG PEN_HEAVY // 12 gauge slug
#define WW2_PEN_SHOTGUN_BUCKSHOT PEN_MEDIUM // 12 gauge buckshot

// BALLISTIC ARMOR
// A bullet loses a flat amount of damage: the armor's rating minus the bullet's own "piercing".
// These are only the examples shown when inspecting ammunition. Each piece's rating is in modular_ww2/code/armor/ratings.dm.
#define WW2_RATING_PADDED 20
#define WW2_RATING_IRON 40
#define WW2_RATING_STEEL_PLATE 60
#define WW2_RATING_BLACKSTEEL 90
// Sacrificial armor, and what matches it: goblin plate and the changeling's chitin.
/// Mage spells do the damage of a 7.62mmR round and pierce armor as well as one. See modular_ww2/code/spellpower.dm.
#define WW2_SPELL_DAMAGE 90
/// Lobbed over obstacles: 25% less.
#define WW2_SPELL_DAMAGE_ARC 68
#define WW2_SPELL_PIERCING (35 * WW2_PIERCING_MULT)
/// Creatures that use the same spells as players deal this share of the damage.
#define WW2_SPELL_CREATURE_MULT 0.67
/// What a mage's attack spell does to walls, doors and structures, by tier. See modular_ww2/code/spell_demolition.dm.
/// For scale: windows have 200, doors 1000, wooden walls 1100, stone walls 1800, brick 2000, iron gates 5000.
#define WW2_WRECK_LIGHT 250
#define WW2_WRECK_MAJOR 600
#define WW2_WRECK_HEAVY 1000
#define WW2_WRECK_ULTIMATE 2500
/// How far grenade fragments fly from a spell that explodes: one big blast, the greatest, and each of several. A frag grenade has 6. See modular_ww2/code/spell_shrapnel.dm.
#define WW2_SPELL_SHRAPNEL_RADIUS 6
#define WW2_SPELL_SHRAPNEL_RADIUS_ULTIMATE 8
#define WW2_SPELL_SHRAPNEL_RADIUS_BARRAGE 3
/// Most fragments that wound one person right where such a spell lands. The spell itself hits them too.
#define WW2_SPELL_CONTACT_FRAGMENTS 3
/// Ringing ears and suppression from a spell that explodes: how far it reaches, and what is close to it. Noise of WW2_TINNITUS_START or more rings at once.
#define WW2_CONCUSSION_RANGE 5
#define WW2_CONCUSSION_RANGE_NEAR 2
#define WW2_CONCUSSION_NOISE 12
#define WW2_CONCUSSION_NOISE_NEAR 20
#define WW2_CONCUSSION_SUPPRESSION 2
#define WW2_CONCUSSION_SUPPRESSION_NEAR 4
/// How long lightning stuns: Arc Bolt, Levinstroke, the big strikes and Greater Thunderstrike. Then how long until any but Arc Bolt can stun the same victim again.
#define WW2_LIGHTNING_STUN_LIGHT (1 SECONDS)
#define WW2_LIGHTNING_STUN_BRIEF (2 SECONDS)
#define WW2_LIGHTNING_STUN (3 SECONDS)
#define WW2_LIGHTNING_STUN_GREAT (4 SECONDS)
#define WW2_LIGHTNING_STUN_IMMUNITY (8 SECONDS)
/// How long the world wavers for somebody who says the name of an Ascendant. See modular_ww2/code/god_names.dm.
#define ASCENDANT_WAVER_TIME (3 SECONDS)
/// The Sleeping Carp, see modular_ww2/code/sleeping_carp.dm. How soon a combo has to be finished, and how long Keelhaul and the nerve pinch last.
#define CARP_STREAK_TIME (5 SECONDS)
#define CARP_KNOCKDOWN_TIME (2 SECONDS)
#define CARP_PINCH_TIME (5 SECONDS)
/// Share of their stamina somebody must have spent before the nerve pinch works.
#define CARP_PINCH_EXHAUSTION 0.9
/// Stamina it costs to swat a projectile aside, per point of its damage, and no less than 1. At 0.05, a 7.62mmR round costs 4.5.
#define CARP_DEFLECT_STAMINA 0.05
/// Taken off the 100% chance to swat a projectile aside.
#define CARP_MEDIUM_ARMOR_PENALTY 40
#define CARP_HEAVY_ARMOR_PENALTY 80
/// Multiplies the health of a verevolf's limbs, which high Constitution has doubled already. See modular_ww2/code/werevolf.dm.
#define WW2_WEREVOLF_LIMB_MULT 2
/// Contracts against machines: the most that come at once, how much more they pay than others, and the share of a region's contracts of these kinds that is against them.
#define MACHINE_CONTRACT_MAX 3
#define MACHINE_CONTRACT_REWARD_MULT 5
#define MACHINE_CONTRACT_SHARE 0.4
/// Share that metal armor takes off whatever damage gets past it, other than from bullets and mage spells. See modular_ww2/code/armor/absorption.dm.
#define WW2_ABSORB_IRON 0.25
#define WW2_ABSORB_STEEL 0.4
#define WW2_ABSORB_BLACKSTEEL 0.55
/// Integrity of each piece of an Arrow Ward or Arcyne Fortress. It was 120, little more than one rifle round.
#define WW2_ARROW_WARD_INTEGRITY 10000

/// Takes 60% off 7.62mmR (90 damage, 35 piercing). Steel plate is 60 and blacksteel is 90.
#define WW2_RATING_SACRIFICIAL 89
/// Bullets below full-power rifle rounds wear it down this much as fast as other armor. The weakest piece survives more than 40 hits from a .44.
#define WW2_SACRIFICIAL_WEAR 0.3
/// Armor rated this high (steel mail) or higher clangs when shot.
#define WW2_RATING_CLANG 50
/// Armor is not even scratched when it blocks this many times the bullet's damage.
#define WW2_OUTCLASSED_MULT 2

// BULLET FLIGHT AND SUPPRESSION
/// Deciseconds per tile, as in IS12-Warfare: 50 tiles per second.
#define WW2_BULLET_SPEED 0.2
/// Highest suppression level. It drops by one a second once the shooting stops.
#define WW2_SUPPRESSION_MAX 5
#define WW2_SUPPRESSION_PER_NEAR_MISS 2
#define WW2_SUPPRESSION_PER_HIT 3
/// How long the shooting must stop before it wears off, one level per second.
#define WW2_SUPPRESSION_GRACE (2 SECONDS)
/// How much further the victim's own shots can stray per level, in degrees to either side.
#define WW2_SUPPRESSION_SPREAD 8
/// Share of their skill at hitting the body part they aim at that the victim loses per level.
#define WW2_SUPPRESSION_ZONE_LOSS 0.15

// RINGING EARS
/// Sound channel of the ringing. Must not be used in code/__DEFINES/sound.dm.
#define CHANNEL_WW2_TINNITUS 1016
/// Noise at which ears start to ring. A pistol shot adds 1, a rifle 1.5, a shotgun 2. See muzzle_blast in gun_effects.dm.
#define WW2_TINNITUS_START 12
/// Most noise ears can hold. One point wears off per second.
#define WW2_TINNITUS_MAX 36
/// How long the shooting must stop before noise wears off.
#define WW2_TINNITUS_GRACE (4 SECONDS)
/// Volume of the ringing at its worst, out of 100.
#define WW2_TINNITUS_VOLUME 12
/// People this close to a shooter take half the noise.
#define WW2_TINNITUS_BYSTANDER_RANGE 2

// BULLET LETHALITY
// Each bullet's damage, piercing and armor_wear_mult are in modular_ww2/code/ammo/bullets.dm.
/// Scales the armor penetration of every bullet and grenade fragment. The .50 is left out, because nothing stops it.
#define WW2_PIERCING_MULT 0.9
/// Percent chance of a critical wound per point of damage that gets past armor. At 1, 45 damage is a 45% chance.
#define WW2_CRITICAL_CHANCE_MULT 1
/// Minimum chance that a critical wound is the worst one for that spot: torn heart, spilled guts or a pierced skull.
/// Bullets with more damage than this left use their damage as the chance instead. Otherwise it is broken ribs, a lung and so on.
#define WW2_WORST_WOUND_MIN_CHANCE 40

/// Percent chance that a round too weak to kill outright ruins the face and cracks the skull of somebody who fires it into their own mouth.
#define WW2_WEAK_MOUTH_SHOT_CHANCE 50
/// Stamina lost per point of damage when armor stops the bullet dead.
#define WW2_STOPPED_STAMINA_MULT 0.1875
/// Armor never stops a bullet completely: this share of its damage always comes through as a bruise, never as a wound.
#define WW2_BLUNT_TRAUMA_SHARE 0.05
#define WW2_BLUNT_TRAUMA_MIN 1
/// Share of that bruise soaked up by a gambeson or padded coif over the spot. See modular_ww2/code/armor/padding.dm.
#define WW2_BRUISE_PADDING 0.75
/// Padded gambesons and heavy padded coifs.
#define WW2_BRUISE_PADDING_HEAVY 0.85
/// Light gambesons and arming caps.
#define WW2_BRUISE_PADDING_LIGHT 0.5
/// Share of a bullet's remaining damage that padding takes off when the bullet gets through better armor over it.
#define WW2_SOFTENING 0.2
/// Padded gambesons and heavy padded coifs.
#define WW2_SOFTENING_HEAVY 0.3
/// Light gambesons and plain coifs.
#define WW2_SOFTENING_LIGHT 0.1
/// Added to the rating of mail against buckshot and fragments.
#define WW2_MAIL_FRAGMENT_BONUS 15
/// Damage multiplier against simple animals and other mindless creatures.
#define WW2_NPC_DAMAGE_MULT 1

// EXPERT DODGERS, in light armor or none. Used by modular_ww2/code/expert_dodger.dm.
/// Percent chance for a gunshot to miss them, at 10 Speed or less. Nothing dodges a .50.
#define WW2_DODGER_MISS_CHANCE 25
/// Added for every point of Speed above 10, up to the maximum.
#define WW2_DODGER_MISS_PER_SPEED 3
#define WW2_DODGER_MISS_MAX 45
/// Taken off the delay between steps. Running is 2 and walking is 3, before the Speed stat.
#define WW2_DODGER_SPEED 0.25

// HEALING, to keep up with gunshots
/// Healing per second of the acolytes' miracles. They last as long as before, so they also heal this much more in all.
#define MIRACLE_HEALING_MULT 3
/// How fast wounds close, from any kind of healing: miracles, potions, sleep, food and so on.
#define WOUND_HEALING_MULT 2

// CROSSBOW BOLTS: share of the damage that gets through armor. Arrows get 0.8, 0.2 and nothing. Used by modular_ww2/code/crossbow_bolts.dm.
/// Bare plate or mail.
#define WW2_BOLT_PASS_ABOVE 0.7
/// Padding, alone or under plate.
#define WW2_BOLT_PASS_EQUAL 0.5
/// Blacksteel.
#define WW2_BOLT_PASS_BELOW 0.2
/// Blacksteel bolts against blacksteel.
#define WW2_BOLT_PASS_BLACKSTEEL 0.3

// MARKSMANSHIP, from 0 to 100: Firearms skill (0 to 6) and Perception added together. Used by modular_ww2/code/guns/marksmanship.dm.
#define WW2_MARKSMANSHIP_PER_SKILL 14
#define WW2_MARKSMANSHIP_PER_PERCEPTION 3
/// Perception at or below this is worth nothing.
#define WW2_MARKSMANSHIP_PER_FLOOR 5
#define WW2_MARKSMANSHIP_MOUNTED_PENALTY 20
/// Aiming at the head, face or neck gets harder past this many tiles, for everybody.
#define WW2_HEADSHOT_SURE_RANGE 2
/// Share of the usual chance lost for each tile past that.
#define WW2_HEADSHOT_LOSS_PER_TILE 0.08
/// The chance never drops below this share of the usual one.
#define WW2_HEADSHOT_MIN_SHARE 0.25

// HOW FAR SHOTS STRAY, in degrees to either side. All of these add up. At 5 tiles a person is about 6 degrees to either side.
/// An aimed shot at 0 marksmanship. Falls to zero at 100.
#define WW2_MAX_SKILL_ERROR 30
/// Firing without aiming at all. Falls to zero as the aim settles.
#define WW2_MAX_UNAIMED_ERROR 25
/// Sustained fire: each round adds this much, the first few degrees are free, and it stops climbing at the maximum.
#define WW2_SUSTAINED_PER_ROUND 1
#define WW2_SUSTAINED_FREE 3
#define WW2_SUSTAINED_MAX 15
/// Deciseconds after the last round before the aim recovers, and how much comes back per decisecond.
#define WW2_SUSTAINED_GRACE 4
#define WW2_SUSTAINED_RECOVERY 0.5

// HITTING THE RIGHT BODY PART
/// Percent chance at 0 marksmanship. 100 at full marksmanship.
#define WW2_ZONE_CHANCE_MIN 10
/// Lost per tile past 5, less so for better shots.
#define WW2_ZONE_CHANCE_PER_TILE 4
/// Eyes, skull, ears, nose and mouth are harder. A near miss hits the head instead.
#define WW2_ZONE_FACE_MULT 0.6

// Aim time in deciseconds = max(floor, base) * WW2_AIM_TIME_MULT * weapon multiplier * between slowest and fastest, by marksmanship.
#define WW2_AIM_BASE 30
#define WW2_AIM_TIME_MULT 0.2
#define WW2_AIM_SLOWEST 2.5
#define WW2_AIM_FASTEST 0.5

#define WW2_SOUND_RIFLE list('modular_ww2/sound/la_fire.ogg', 'modular_ww2/sound/la_fire2.ogg', 'modular_ww2/sound/la_fire3.ogg', 'modular_ww2/sound/la_fire4.ogg')
#define WW2_SOUND_PISTOL list('modular_ww2/sound/pistol1.ogg', 'modular_ww2/sound/pistol2.ogg', 'modular_ww2/sound/pistol3.ogg', 'modular_ww2/sound/pistol4.ogg', 'modular_ww2/sound/pistol5.ogg')
#define WW2_SOUND_SHOTGUN list('modular_ww2/sound/shotgun1.ogg')
#define WW2_SOUND_RATTLESNAKE list('modular_ww2/sound/newrifle1.ogg', 'modular_ww2/sound/newrifle2.ogg', 'modular_ww2/sound/newrifle3.ogg', 'modular_ww2/sound/rattlesnake_fire.ogg')
#define WW2_SOUND_REVOLVER list('modular_ww2/sound/revolverfire1.ogg', 'modular_ww2/sound/webleyfire.ogg', 'modular_ww2/sound/garlandfire.ogg', 'modular_ww2/sound/revolverfire2.ogg', 'modular_ww2/sound/revolverfire3.ogg')
#define WW2_SOUND_CARBINE list('modular_ww2/sound/mauser_fire.ogg', 'modular_ww2/sound/mauser_fire2.ogg')
#define WW2_SOUND_LEWIS list('modular_ww2/sound/lewisfire.ogg', 'modular_ww2/sound/lewisfire2.ogg', 'modular_ww2/sound/lewisfire3.ogg')
#define WW2_SOUND_DP47 list('modular_ww2/sound/dp47fire.ogg', 'modular_ww2/sound/dp47fire2.ogg', 'modular_ww2/sound/dp47fire3.ogg')
#define WW2_SOUND_COLT list('modular_ww2/sound/colt_fire.ogg', 'modular_ww2/sound/colt_fire2.ogg', 'modular_ww2/sound/colt_fire3.ogg')
#define WW2_SOUND_LEVER list('modular_ww2/sound/leveractionfire.ogg', 'modular_ww2/sound/leveractionfire2.ogg', 'modular_ww2/sound/leveractionfire3.ogg', 'modular_ww2/sound/leveractionfire4.ogg')
#define WW2_SOUND_AUTOSHOTGUN list('modular_ww2/sound/autosgfire.ogg', 'modular_ww2/sound/autosg2fire.ogg')
#define WW2_SOUND_DISTANT_LIGHT list('modular_ww2/sound/light_distant2.ogg', 'modular_ww2/sound/light_distant3.ogg')
#define WW2_SOUND_DISTANT_MEDIUM list('modular_ww2/sound/distant_generic1.ogg', 'modular_ww2/sound/distant_generic2.ogg', 'modular_ww2/sound/distant_generic3.ogg', 'modular_ww2/sound/distant_generic4.ogg', 'modular_ww2/sound/distant_generic5.ogg')
#define WW2_SOUND_DISTANT_HEAVY list('modular_ww2/sound/heavy_distant1.ogg', 'modular_ww2/sound/heavy_distant2.ogg', 'modular_ww2/sound/heavy_distant3.ogg')
#define WW2_SOUND_SHELL_INSERT list('modular_ww2/sound/shell_insert1.ogg', 'modular_ww2/sound/shell_insert2.ogg')
#define WW2_SOUND_REVOLVER_INSERT list('modular_ww2/sound/revolverload1.ogg', 'modular_ww2/sound/revolverload2.ogg', 'modular_ww2/sound/revolverload3.ogg')
#define WW2_SOUND_CASING_FALL list('modular_ww2/sound/casingfall1.ogg', 'modular_ww2/sound/casingfall2.ogg', 'modular_ww2/sound/casingfall3.ogg')
#define WW2_SOUND_SHELL_FALL list('modular_ww2/sound/shotgun_fall.ogg')
// HOW FAR EXPLOSIONS CARRY, in tiles. Used by modular_ww2/code/explosion_sounds.dm.
/// The blast itself is heard at least this far.
#define WW2_EXPLOSION_NEAR_RANGE 18
/// Beyond that, the distant rumble: of small blasts, and of grenades and everything bigger.
#define WW2_EXPLOSION_FAR_RANGE_SMALL 40
#define WW2_EXPLOSION_FAR_RANGE_BIG 70
/// Lower keeps explosions loud for longer before they fade. 1 is an even fade.
#define WW2_EXPLOSION_FALLOFF 0.7

/// Explosions, by size. See modular_ww2/code/explosion_sounds.dm.
#define WW2_SOUND_EXPLOSION_SMALL list('modular_ww2/sound/is12/explosion_Small1.ogg', 'modular_ww2/sound/is12/explosion_Small2.ogg', 'modular_ww2/sound/is12/explosion_Small3.ogg', 'modular_ww2/sound/is12/grenade_exp.ogg')
#define WW2_SOUND_EXPLOSION_BIG list('modular_ww2/sound/explosives/arty1.ogg', 'modular_ww2/sound/explosives/arty2.ogg', 'modular_ww2/sound/explosives/arty3.ogg', 'modular_ww2/sound/explosives/arty4.ogg', 'modular_ww2/sound/explosives/arty5.ogg', 'modular_ww2/sound/explosives/arty6.ogg')
#define WW2_SOUND_EXPLOSION_HUGE list('modular_ww2/sound/explosives/mortarexplo1.ogg', 'modular_ww2/sound/explosives/mortarexplo2.ogg', 'modular_ww2/sound/explosives/mortarexplo3.ogg')
#define WW2_SOUND_EXPLOSION_FAR_BIG list('modular_ww2/sound/is12/explosionfarnew.ogg', 'modular_ww2/sound/is12/explosionfar.ogg')
#define WW2_SOUND_EXPLOSION_FAR_SMALL list('modular_ww2/sound/is12/explosionsmallfarnew.ogg')
/// Bullets striking steel or better on the head, and only there.
#define WW2_SOUND_HELMET_HIT list('modular_ww2/sound/is12/helmhit1.ogg', 'modular_ww2/sound/is12/helmhit2.ogg', 'modular_ww2/sound/is12/helmhit3.ogg', 'modular_ww2/sound/is12/helmhit4.ogg', 'modular_ww2/sound/is12/helmhit5.ogg')
/// Bullets striking steel or better anywhere else.
#define WW2_SOUND_BODY_ARMOR_HIT list('modular_ww2/sound/is12/armorhit1.ogg', 'modular_ww2/sound/is12/armorhit2.ogg', 'modular_ww2/sound/is12/armorhit3.ogg', 'modular_ww2/sound/is12/armorhit4.ogg', 'sound/combat/hits/armor/plate_blunt (1).ogg', 'sound/combat/hits/armor/plate_blunt (2).ogg', 'sound/combat/hits/armor/plate_blunt (3).ogg')
/// Taking a gun in hand.
#define WW2_SOUND_GUN_GRAB list('modular_ww2/sound/is12/gunpickup1.ogg', 'modular_ww2/sound/is12/gunpickup2.ogg', 'modular_ww2/sound/is12/gunpickup3.ogg')
/// Bullets passing close to a player.
#define WW2_SOUND_NEAR_MISS list('modular_ww2/sound/is12/miss1.ogg', 'modular_ww2/sound/is12/miss2.ogg', 'modular_ww2/sound/is12/miss3.ogg', 'modular_ww2/sound/is12/miss4.ogg')
/// Bullets striking a body, or anything softer than steel.
#define WW2_SOUND_FLESH_HIT list('modular_ww2/sound/is12/bullethit2.ogg', 'modular_ww2/sound/is12/bullethit3.ogg')
