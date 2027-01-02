// The guns that migrant waves bring, on top of what they carry already. How it works is in role_arms.dm.
// Mages and pugilists among them get none (firearm_aversion.dm), and neither do priests, servants, slaves, prisoners and the like.

// The 117th Holy Crusade

/datum/ww2_issue/migrant/crusade_captain
	classes = list(
		/datum/advclass/crusader_Captain,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Reaper (semi-automatic rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/reaper,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/reaper = list(/obj/item/ammo_box/modern/clip/reaper = 3),
	)

/datum/ww2_issue/migrant/crusade_cleric
	classes = list(
		/datum/advclass/crusader_cleric,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Trenchsweeper (two-handed pistol, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/pistol/broomhandle,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/broomhandle = list(/obj/item/ammo_box/modern/clip/broomhandle = 3),
	)

/datum/ww2_issue/migrant/crusade_paladin
	classes = list(
		/datum/advclass/crusader_paladin,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Eternal (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/eternal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/migrant/crusade_footman
	classes = list(
		/datum/advclass/crusader_footman,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Order (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/perserdun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

/datum/ww2_issue/migrant/crusade_marksman
	classes = list(
		/datum/advclass/crusader_marksman,
	)
	firearms_skill = SKILL_LEVEL_EXPERT
	arms = list(
		"Springer (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 5),
	)

// The Czwarteki Retinue

/datum/ww2_issue/migrant/czwarteki_nobles
	classes = list(
		/datum/advclass/czwarteki/lord,
		/datum/advclass/czwarteki/heir,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Galinha (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/offiseroluger,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/offiseroluger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
	)

/datum/ww2_issue/migrant/czwarteki_hussar
	classes = list(
		/datum/advclass/czwarteki/hussar,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Marland (pistol carbine, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/risvocarb,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/risvocarb = list(/obj/item/ammo_box/modern/clip/pistol = 4),
	)

/datum/ww2_issue/migrant/czwarteki_retainer
	classes = list(
		/datum/advclass/czwarteki/retainer,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Order (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/perserdun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

// The Fablefield Troupe

/datum/ww2_issue/migrant/fablefield
	migrant_roles = list(
		/datum/migrant_role/fablefield/goliard,
		/datum/migrant_role/fablefield/troubadour,
	)
	pouch = FALSE
	arms = list(
		"Land (snubnose revolver, .380)" = /obj/item/gun/ballistic/modern/revolver/snub,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/snub = list(/obj/item/ammo_box/modern/speedloader/snub = 2),
	)

// EA-Hasir's Gold Caravan

/datum/ww2_issue/migrant/gold_merchant
	classes = list(
		/datum/advclass/merchantEA,
	)
	pouch = FALSE
	arms = list(
		"Kesha (break-open revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/webley,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/webley = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
	)

/datum/ww2_issue/migrant/gold_guard
	classes = list(
		/datum/advclass/guard,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Mare (short lever-action, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leverleg,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leverleg = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

// The Grenzelhoftian Envoy

/datum/ww2_issue/migrant/grenzel_envoy
	classes = list(
		/datum/advclass/grenzel_envoy,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Confessor (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/luger,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/luger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
	)

/datum/ww2_issue/migrant/grenzel_guard
	classes = list(
		/datum/advclass/grenzel_guard,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Springer (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

// The Gronn Raiding Party

/datum/ww2_issue/migrant/gronn_warriors
	migrant_roles = list(
		/datum/migrant_role/gronn/chieftain,
		/datum/migrant_role/gronn/warrior,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

/datum/ww2_issue/migrant/gronn_tribal
	migrant_roles = list(
		/datum/migrant_role/gronn/tribal,
	)
	unstamped = TRUE
	arms = list(
		"Rattlesnake (one-shot rifle, .577)" = /obj/item/gun/ballistic/modern/action/rifle/rattlesnake,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/rattlesnake = list(/obj/item/ammo_box/modern/handful/rattlesnake = 2),
	)

// The Hammerholdian Reavers

/datum/ww2_issue/migrant/hammerhold
	migrant_roles = list(
		/datum/migrant_role/hammerhold/jarl,
		/datum/migrant_role/hammerhold/huscarl,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	arms = list(
		"Hare (lever-action shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/levershotgun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/levershotgun = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

// The Court of Heartfelt

/datum/ww2_issue/migrant/heartfelt_nobles
	classes = list(
		/datum/advclass/heartfelt/lord/lord,
		/datum/advclass/heartfelt/hand/marshal,
		/datum/advclass/heartfelt/hand/steward,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Garland (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/grandmaster,
		"Confessor (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/luger,
		"Fury (pistol, .45)" = /obj/item/gun/ballistic/modern/action/pistol/fury,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/grandmaster = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
		/obj/item/gun/ballistic/modern/action/pistol/luger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
		/obj/item/gun/ballistic/modern/action/pistol/fury = list(/obj/item/ammo_box/magazine/modern/fury = 2),
	)

/datum/ww2_issue/migrant/heartfelt_knight
	classes = list(
		/datum/advclass/heartfelt/knight,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Reaper (semi-automatic rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/reaper,
		"Hero (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/risvon,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/reaper = list(/obj/item/ammo_box/modern/clip/reaper = 3),
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/migrant/heartfelt_houseguard
	classes = list(
		/datum/advclass/heartfelt/retinue/houseguard,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Order (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/perserdun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

/datum/ww2_issue/migrant/heartfelt_missilite
	classes = list(
		/datum/advclass/heartfelt/retinue/housearb,
	)
	firearms_skill = SKILL_LEVEL_EXPERT
	arms = list(
		"Springer (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 5),
	)

/datum/ww2_issue/migrant/heartfelt_squire
	classes = list(
		/datum/advclass/heartfelt/retinue/squire,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Harland (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/harland,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/harland = list(/obj/item/ammo_box/modern/clip/pistol = 2),
	)

/datum/ww2_issue/migrant/heartfelt_physician
	classes = list(
		/datum/advclass/heartfelt/retinue/physician,
	)
	pouch = FALSE
	arms = list(
		"Land (snubnose revolver, .380)" = /obj/item/gun/ballistic/modern/revolver/snub,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/snub = list(/obj/item/ammo_box/modern/speedloader/snub = 2),
	)

// The Knightly Journey

/datum/ww2_issue/migrant/kj_knights
	classes = list(
		/datum/advclass/kj_knight,
		/datum/advclass/kj_knight_outrider,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Judge (revolving rifle, .45 Long Colt)" = /obj/item/gun/ballistic/modern/revolver/judge,
		"Hero (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/risvon,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/judge = list(/obj/item/ammo_box/modern/handful/judge = 3),
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/migrant/kj_squires
	classes = list(
		/datum/advclass/kj_squire,
		/datum/advclass/kj_squire_hobelar,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Harland (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/harland,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/harland = list(/obj/item/ammo_box/modern/clip/pistol = 2),
	)

/datum/ww2_issue/migrant/kj_bidower
	classes = list(
		/datum/advclass/kj_squire_bidower,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

/datum/ww2_issue/migrant/kj_campwright
	classes = list(
		/datum/advclass/kj_follower/campwright,
	)
	arms = list(
		"Ranger (double barrel, 12 gauge)" = /obj/item/gun/ballistic/modern/revolver/doublebarrel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/doublebarrel = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2),
	)

// The Otavan Emissary

/datum/ww2_issue/migrant/otavan_envoy
	classes = list(
		/datum/advclass/otavan_envoy,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Liberation (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/commandant,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/commandant = list(/obj/item/ammo_box/modern/clip/pistol = 2),
	)

/datum/ww2_issue/migrant/otavan_knight
	classes = list(
		/datum/advclass/otavan_knight,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Eternal (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/eternal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/migrant/otavan_guard
	classes = list(
		/datum/advclass/otavan_guard,
	)
	firearms_skill = SKILL_LEVEL_EXPERT
	arms = list(
		"Regal (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 4),
	)

// The Zybantine Slavers

/datum/ww2_issue/migrant/slaver_master
	classes = list(
		/datum/advclass/slaver/master,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	pouch = FALSE
	arms = list(
		"Pace (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/pace,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/pace = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
	)

/datum/ww2_issue/migrant/slaver_blade
	classes = list(
		/datum/advclass/slaver/mercenary/blade,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	arms = list(
		"Mare (short lever-action, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leverleg,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leverleg = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

/datum/ww2_issue/migrant/slaver_whip
	classes = list(
		/datum/advclass/slaver/mercenary/whip,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	pouch = FALSE
	arms = list(
		"Persuader (pocket shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/revolver/sawedoff,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/sawedoff = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2),
	)

/datum/ww2_issue/migrant/slaver_marksman
	classes = list(
		/datum/advclass/slaver/mercenary/crossbow,
	)
	firearms_skill = SKILL_LEVEL_EXPERT
	unstamped = TRUE
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

// The Unknightly Journey

/datum/ww2_issue/migrant/ukj_knights
	classes = list(
		/datum/advclass/ukj_dark_itinerant,
		/datum/advclass/ukj_dark_itinerant_harbinger,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	arms = list(
		"Judge (revolving rifle, .45 Long Colt)" = /obj/item/gun/ballistic/modern/revolver/judge,
		"Hero (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/risvon,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/judge = list(/obj/item/ammo_box/modern/handful/judge = 3),
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/migrant/ukj_varlets
	classes = list(
		/datum/advclass/ukj_varlet,
		/datum/advclass/ukj_varlet_stablehand,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	pouch = FALSE
	arms = list(
		"Harland (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/harland,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/harland = list(/obj/item/ammo_box/modern/clip/pistol = 2),
	)

/datum/ww2_issue/migrant/ukj_harrier
	classes = list(
		/datum/advclass/ukj_varlet_harrier,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

// The Zybantine Emir

/datum/ww2_issue/migrant/zybantine_emir
	classes = list(
		/datum/advclass/zybantine_emir,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	pouch = FALSE
	arms = list(
		"Garland (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/grandmaster,
		"Pace (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/pace,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/grandmaster = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
		/obj/item/gun/ballistic/modern/revolver/pace = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
	)

/datum/ww2_issue/migrant/zybantine_courtiers
	classes = list(
		/datum/advclass/zybantine_amirah,
		/datum/advclass/zybantine_advisor,
	)
	pouch = FALSE
	arms = list(
		"Land (snubnose revolver, .380)" = /obj/item/gun/ballistic/modern/revolver/snub,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/snub = list(/obj/item/ammo_box/modern/speedloader/snub = 2),
	)

/datum/ww2_issue/migrant/zybantine_janissary
	classes = list(
		/datum/advclass/zybantine_janissary,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	arms = list(
		"Flicker (semi-automatic rifle, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/enfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/enfield = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
	)

// The Assassin Hit, armed like other assassins

/datum/ww2_issue/migrant/assassins
	migrant_roles = list(
		/datum/migrant_role/assassin,
	)
	firearms_skill = SKILL_LEVEL_JOURNEYMAN
	unstamped = TRUE
	pouch = FALSE
	arms = list(
		"Infiltrator (pistol, 20 rounds, can't be reloaded)" = /obj/item/gun/ballistic/modern/action/pistol/infiltrator,
		"Land (snubnose revolver, .380)" = /obj/item/gun/ballistic/modern/revolver/snub,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/snub = list(/obj/item/ammo_box/modern/speedloader/snub = 2),
	)
