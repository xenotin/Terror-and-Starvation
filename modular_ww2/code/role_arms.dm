/**
 * What each role knows about guns, and which gun it starts with.
 *
 * Both run at the end of /datum/advclass/proc/equipme(), on top of whatever the class already gives.
 * To change a role, edit the lists here; the job files don't need touching.
 * Any class that comes with mage aspects gets no gun, whatever its job.
 */

/// Starting firearms skill by job title. Anyone not listed gets WW2_DEFAULT_FIREARMS. Never lowers what a class already has.
GLOBAL_LIST_INIT(ww2_firearms_by_job, list(
	// No reason to have ever held one.
	"Bishop" = SKILL_LEVEL_NONE,
	"Acolyte" = SKILL_LEVEL_NONE,
	"Druid" = SKILL_LEVEL_NONE,
	"Keeper" = SKILL_LEVEL_NONE,
	"Churchling" = SKILL_LEVEL_NONE,
	"Court Chaplain" = SKILL_LEVEL_NONE,
	"Palace Chaplain" = SKILL_LEVEL_NONE,
	"Painter" = SKILL_LEVEL_NONE,
	"Inkbearer" = SKILL_LEVEL_NONE,
	"Maris" = SKILL_LEVEL_NONE,
	"Court Magician" = SKILL_LEVEL_NONE,
	"Magicians Associate" = SKILL_LEVEL_NONE,
	"Lunatic" = SKILL_LEVEL_NONE,
	"Beggar" = SKILL_LEVEL_NONE,
	"Vagabond" = SKILL_LEVEL_NONE,
	"Slave" = SKILL_LEVEL_NONE,
	"Palace Slave" = SKILL_LEVEL_NONE,
	"Head Slave" = SKILL_LEVEL_NONE,
	"Chieftain" = SKILL_LEVEL_NONE,
	"Tribal Shaman" = SKILL_LEVEL_NONE,
	"Tribal Guard" = SKILL_LEVEL_NONE,
	"Tribal Rabble" = SKILL_LEVEL_NONE,
	"Tribal Villager" = SKILL_LEVEL_NONE,
	"Gnoll" = SKILL_LEVEL_NONE,
	"Goblin" = SKILL_LEVEL_NONE,
	"Greater Skeleton" = SKILL_LEVEL_NONE,
	"Fortified Skeleton" = SKILL_LEVEL_NONE,
	// Shown which end is which.
	"Steward" = SKILL_LEVEL_APPRENTICE,
	"Councillor" = SKILL_LEVEL_APPRENTICE,
	"Seneschal" = SKILL_LEVEL_APPRENTICE,
	"Consort" = SKILL_LEVEL_APPRENTICE,
	"Consort Dowager" = SKILL_LEVEL_APPRENTICE,
	"Prince" = SKILL_LEVEL_APPRENTICE,
	"Suitor" = SKILL_LEVEL_APPRENTICE,
	"Head Physician" = SKILL_LEVEL_APPRENTICE,
	"Guildmaster" = SKILL_LEVEL_APPRENTICE,
	"Guildsman" = SKILL_LEVEL_APPRENTICE,
	"Shophand" = SKILL_LEVEL_APPRENTICE,
	"Innkeeper" = SKILL_LEVEL_APPRENTICE,
	"Bathmaster" = SKILL_LEVEL_APPRENTICE,
	"Slaver" = SKILL_LEVEL_APPRENTICE,
	"Templar" = SKILL_LEVEL_APPRENTICE,
	"Absolver" = SKILL_LEVEL_APPRENTICE,
	"Adventurer" = SKILL_LEVEL_APPRENTICE,
	"Migrant" = SKILL_LEVEL_APPRENTICE,
	"Wretch" = SKILL_LEVEL_APPRENTICE,
	"Squire" = SKILL_LEVEL_APPRENTICE,
	"Hand of Heartfelt" = SKILL_LEVEL_APPRENTICE,
	"Heartfeltian Retinue" = SKILL_LEVEL_APPRENTICE,
	// Drilled.
	"Grand Duke" = SKILL_LEVEL_JOURNEYMAN,
	"Hand" = SKILL_LEVEL_JOURNEYMAN,
	"Marshal" = SKILL_LEVEL_JOURNEYMAN,
	"Baron" = SKILL_LEVEL_JOURNEYMAN,
	"Merchant" = SKILL_LEVEL_JOURNEYMAN,
	"Knight Captain" = SKILL_LEVEL_JOURNEYMAN,
	"Knight" = SKILL_LEVEL_JOURNEYMAN,
	"Inquisitor" = SKILL_LEVEL_JOURNEYMAN,
	"Orthodoxist" = SKILL_LEVEL_JOURNEYMAN,
	"Court Agent" = SKILL_LEVEL_JOURNEYMAN,
	"Assassin" = SKILL_LEVEL_JOURNEYMAN,
	"Bandit" = SKILL_LEVEL_JOURNEYMAN,
	"Lord of Heartfelt" = SKILL_LEVEL_JOURNEYMAN,
	"Knight of Heartfelt" = SKILL_LEVEL_JOURNEYMAN,
	"Cataphract" = SKILL_LEVEL_JOURNEYMAN,
	"Janissary" = SKILL_LEVEL_JOURNEYMAN,
	"Janissary Sergeant" = SKILL_LEVEL_JOURNEYMAN,
	"Azeb" = SKILL_LEVEL_JOURNEYMAN,
	"Azeb Agha" = SKILL_LEVEL_JOURNEYMAN,
	"Slave Master" = SKILL_LEVEL_JOURNEYMAN,
	// Soldiers by trade: the whole garrison but its squires, and every mercenary.
	"Sergeant" = SKILL_LEVEL_EXPERT,
	"Man at Arms" = SKILL_LEVEL_EXPERT,
	"Watch Captain" = SKILL_LEVEL_EXPERT,
	"City Guard" = SKILL_LEVEL_EXPERT,
	"Master Warden" = SKILL_LEVEL_EXPERT,
	"Warden" = SKILL_LEVEL_EXPERT,
	"Vanguard" = SKILL_LEVEL_EXPERT,
	"Veteran" = SKILL_LEVEL_EXPERT,
	"Rookie" = SKILL_LEVEL_EXPERT,
	"Retainer" = SKILL_LEVEL_EXPERT,
	"Dungeoneer" = SKILL_LEVEL_EXPERT,
	"Mercenary" = SKILL_LEVEL_EXPERT,
))

/// Guards whose bow or crossbow training (Journeyman or better) carries over to Expert firearms. Most of them start as Experts anyway.
GLOBAL_LIST_INIT(ww2_marksman_guards, list(
	"Knight Captain", "Knight", "Sergeant", "Man at Arms", "Watch Captain", "City Guard",
	"Master Warden", "Warden", "Vanguard", "Veteran", "Retainer",
	"Cataphract", "Janissary", "Janissary Sergeant", "Azeb", "Azeb Agha",
))

/// Casters and shamans in jobs that otherwise know guns. They learn nothing and get no gun.
GLOBAL_LIST_INIT(ww2_gunless_classes, list(
	/datum/advclass/mercenary/atgervi/shaman,
	/datum/advclass/mercenary/desert_rider/almah,
	/datum/advclass/mercenary/grenzelhoft/mage,
	/datum/advclass/mercenary/newmoon,
	/datum/advclass/mercenary/warscholar,
	/datum/advclass/mercenary/warscholar/pontifex,
	/datum/advclass/mercenary/warscholar/vizier,
))

/// Jobs whose starting gun and ammunition never went past the Crown. Everyone else's carry its stamp, see tax_stamp.dm.
GLOBAL_LIST_INIT(ww2_unstamped_jobs, list(
	"Bathmaster",
))

/// The same, by class: townsfolk on the wrong side of the law. Any gun they ever start with has no serial number.
GLOBAL_LIST_INIT(ww2_unstamped_classes, list(
	/datum/advclass/thug,
))

/// What a job is handed on arrival. One of `arms` is picked; each gun starts loaded and brings its own entry in `ammunition`.
/datum/ww2_issue
	/// Job titles this applies to.
	var/list/jobs
	/// Or the exact classes it applies to. These win over job titles.
	var/list/classes
	/// Or migrant roles, for those who have no class.
	var/list/migrant_roles
	/// Firearms skill it teaches, if they don't have more already.
	var/firearms_skill
	/// The gun and ammunition never went past the Crown.
	var/unstamped = FALSE
	/// Label shown in the menu = gun. With only one, no menu is shown.
	var/list/arms
	/// Gun = list(ammunition = how many).
	var/list/ammunition
	/// Whether the ammunition comes in an ammo pouch.
	var/pouch = TRUE

/datum/ww2_issue/man_at_arms
	jobs = list("Man at Arms")
	arms = list("Order" = /obj/item/gun/ballistic/modern/action/rifle/perserdun)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 4),
	)

/datum/ww2_issue/city_watch
	jobs = list("City Guard")
	arms = list("Rattlesnake" = /obj/item/gun/ballistic/modern/action/rifle/rattlesnake)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/rattlesnake = list(/obj/item/ammo_box/modern/handful/rattlesnake = 4),
	)

/datum/ww2_issue/knight
	jobs = list("Knight")
	arms = list(
		"Patience (anti-materiel rifle, .50)" = /obj/item/gun/ballistic/modern/action/rifle/patience,
		"Leonard (light machine gun, .30)" = /obj/item/gun/ballistic/modern/action/rifle/lewis,
		"Redeemer (light machine gun, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/dp47,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/patience = list(/obj/item/ammo_box/modern/carton/amr = 3),
		/obj/item/gun/ballistic/modern/action/rifle/lewis = list(/obj/item/ammo_box/magazine/modern/lewis = 2),
		/obj/item/gun/ballistic/modern/action/rifle/dp47 = list(/obj/item/ammo_box/magazine/modern/dp47 = 2),
	)

/datum/ww2_issue/sergeant
	jobs = list("Sergeant")
	arms = list(
		"Liberation (9mm, clip-loaded)" = /obj/item/gun/ballistic/modern/action/pistol/commandant,
		"Marland (9mm, clip-loaded)" = /obj/item/gun/ballistic/modern/action/pistol/risvocarb,
		"Certain Fury (.45, magazines)" = /obj/item/gun/ballistic/modern/action/pistol/mpcolt,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/commandant = list(/obj/item/ammo_box/modern/clip/pistol = 6),
		/obj/item/gun/ballistic/modern/action/pistol/risvocarb = list(/obj/item/ammo_box/modern/clip/pistol = 6),
		/obj/item/gun/ballistic/modern/action/pistol/mpcolt = list(/obj/item/ammo_box/magazine/modern/cfmag = 3),
	)

/datum/ww2_issue/warden
	jobs = list("Warden")
	arms = list(
		"Springer (bolt-action, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
		"Regal (bolt-action, holds 8, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
		"Dragoon (suppressed semi-automatic, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/mondragon,
		"Reaper (semi-automatic, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/reaper,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 3),
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 3),
		/obj/item/gun/ballistic/modern/action/rifle/mondragon = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
		/obj/item/gun/ballistic/modern/action/rifle/reaper = list(/obj/item/ammo_box/modern/clip/reaper = 3),
	)

/datum/ww2_issue/master_warden
	jobs = list("Master Warden")
	arms = list(
		"Reaper (semi-automatic, 7.62mmR, extra ammunition)" = /obj/item/gun/ballistic/modern/action/rifle/reaper,
		"Patience (anti-materiel rifle, .50)" = /obj/item/gun/ballistic/modern/action/rifle/patience,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/reaper = list(/obj/item/ammo_box/modern/clip/reaper = 7),
		/obj/item/gun/ballistic/modern/action/rifle/patience = list(/obj/item/ammo_box/modern/carton/amr = 3),
	)

/datum/ww2_issue/inquisitor
	jobs = list("Inquisitor")
	arms = list(
		"Patience (anti-materiel rifle, .50)" = /obj/item/gun/ballistic/modern/action/rifle/patience,
		"Eternal (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/eternal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/patience = list(/obj/item/ammo_box/modern/carton/amr = 3),
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(
			/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2,
			/obj/item/ammo_box/modern/handful/shotgun = 1,
		),
	)

/datum/ww2_issue/duke
	jobs = list("Grand Duke")
	pouch = FALSE
	arms = list(
		"Confessor (9mm)" = /obj/item/gun/ballistic/modern/action/pistol/luger,
		"Preacher (9mm, long barrel)" = /obj/item/gun/ballistic/modern/action/pistol/artyluger,
		"Galinha (9mm)" = /obj/item/gun/ballistic/modern/action/pistol/offiseroluger,
		"Fury (.45)" = /obj/item/gun/ballistic/modern/action/pistol/fury,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/luger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
		/obj/item/gun/ballistic/modern/action/pistol/artyluger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
		/obj/item/gun/ballistic/modern/action/pistol/offiseroluger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
		/obj/item/gun/ballistic/modern/action/pistol/fury = list(/obj/item/ammo_box/magazine/modern/fury = 2),
	)

/datum/ww2_issue/notable
	jobs = list(
		"Merchant", "Hand", "Steward", "Marshal", "Baron", "Consort", "Consort Dowager",
		"Knight Captain", "Watch Captain", "Guildmaster", "Bathmaster", "Head Physician",
	)
	pouch = FALSE
	arms = list(
		"Garland (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/grandmaster,
		"Kesha (break-open revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/webley,
		"Confessor (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/luger,
		"Fury (pistol, .45)" = /obj/item/gun/ballistic/modern/action/pistol/fury,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/grandmaster = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
		/obj/item/gun/ballistic/modern/revolver/webley = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
		/obj/item/gun/ballistic/modern/action/pistol/luger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
		/obj/item/gun/ballistic/modern/action/pistol/fury = list(/obj/item/ammo_box/magazine/modern/fury = 2),
	)

/datum/ww2_issue/dungeoneer
	jobs = list("Dungeoneer")
	pouch = FALSE
	arms = list(
		"Persuader (pocket shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/revolver/sawedoff,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/sawedoff = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2),
	)

/datum/ww2_issue/veteran
	jobs = list("Veteran")
	arms = list(
		"Regal (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
		"Judge (revolving rifle, .45 Long Colt)" = /obj/item/gun/ballistic/modern/revolver/judge,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 3),
		/obj/item/gun/ballistic/modern/revolver/judge = list(/obj/item/ammo_box/modern/handful/judge = 3),
	)

/datum/ww2_issue/vanguard
	jobs = list("Vanguard")
	arms = list(
		"Hero (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/risvon,
		"Flicker (semi-automatic rifle, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/enfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
		/obj/item/gun/ballistic/modern/action/rifle/enfield = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
	)

/datum/ww2_issue/recruit
	jobs = list("Squire", "Rookie")
	pouch = FALSE
	arms = list(
		"Harland (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/harland,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/harland = list(/obj/item/ammo_box/modern/clip/pistol = 2),
	)

/datum/ww2_issue/innkeeper
	jobs = list("Innkeeper")
	pouch = FALSE
	arms = list(
		"Ranger (double barrel, 12 gauge)" = /obj/item/gun/ballistic/modern/revolver/doublebarrel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/doublebarrel = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2),
	)

/// Instead of the other Hands' sidearm.
/datum/ww2_issue/spymaster
	classes = list(
		/datum/advclass/hand/spymaster,
	)
	arms = list(
		"Dragoon (suppressed semi-automatic rifle, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/mondragon,
		"Infiltrator (pistol, 20 rounds, can't be reloaded)" = /obj/item/gun/ballistic/modern/action/pistol/infiltrator,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/mondragon = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
	)

/datum/ww2_issue/hidden_hand
	jobs = list("Court Agent", "Assassin")
	pouch = FALSE
	arms = list(
		"Infiltrator (pistol, 20 rounds, can't be reloaded)" = /obj/item/gun/ballistic/modern/action/pistol/infiltrator,
		"Land (snubnose revolver, .380)" = /obj/item/gun/ballistic/modern/revolver/snub,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/snub = list(/obj/item/ammo_box/modern/speedloader/snub = 2),
	)

/datum/ww2_issue/orthodoxist
	jobs = list("Orthodoxist")
	arms = list(
		"Trenchsweeper (two-handed pistol, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/pistol/broomhandle,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/broomhandle = list(/obj/item/ammo_box/modern/clip/broomhandle = 3),
	)

/datum/ww2_issue/arbalist
	classes = list(
		/datum/advclass/arbalist,
	)
	arms = list(
		"Eternal (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/eternal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/bow_hunter
	classes = list(
		/datum/advclass/hunter,
	)
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

// Mercenaries: one gun to a company.

/datum/ww2_issue/mercenary_northerners
	classes = list(
		/datum/advclass/mercenary/atgervi,
		/datum/advclass/mercenary/hammerhold,
		/datum/advclass/mercenary/hammerhold_heavy,
	)
	arms = list(
		"Hare (lever-action shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/levershotgun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/levershotgun = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/mercenary_black_oak
	classes = list(
		/datum/advclass/mercenary/blackoak,
		/datum/advclass/mercenary/blackoak/ranger,
	)
	arms = list(
		"Flicker (semi-automatic rifle, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/enfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/enfield = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
	)

/datum/ww2_issue/mercenary_condottieri
	classes = list(
		/datum/advclass/mercenary/condottiero,
	)
	arms = list(
		"Marland (pistol carbine, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/risvocarb,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/risvocarb = list(/obj/item/ammo_box/modern/clip/pistol = 4),
	)

/datum/ww2_issue/mercenary_crocs
	classes = list(
		/datum/advclass/mercenary/crocs,
		/datum/advclass/mercenary/crocsass,
	)
	pouch = FALSE
	arms = list(
		"Jackal (pistol, .22)" = /obj/item/gun/ballistic/modern/action/pistol/jackal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/jackal = list(/obj/item/ammo_box/magazine/modern/jackal = 2),
	)

/datum/ww2_issue/mercenary_desert_riders
	classes = list(
		/datum/advclass/mercenary/desert_rider,
		/datum/advclass/mercenary/desert_rider/zeybek,
	)
	arms = list(
		"Mare (short lever-action, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leverleg,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leverleg = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

/datum/ww2_issue/mercenary_ferentians
	classes = list(
		/datum/advclass/mercenary/ferentia,
		/datum/advclass/mercenary/ferentia/sellspear,
		/datum/advclass/mercenary/ferentia/sellblade,
		/datum/advclass/mercenary/ferentia/thug,
		/datum/advclass/mercenary/ferentia/longbowman,
	)
	arms = list(
		"Ranger (double barrel, 12 gauge)" = /obj/item/gun/ballistic/modern/revolver/doublebarrel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/doublebarrel = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2),
	)

/datum/ww2_issue/mercenary_forlorn_hope
	classes = list(
		/datum/advclass/mercenary/forlorn,
	)
	arms = list(
		"Regal (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

/datum/ww2_issue/mercenary_freifechters
	classes = list(
		/datum/advclass/mercenary/freelancer,
		/datum/advclass/mercenary/freelancer_lancer,
		/datum/advclass/mercenary/freelancer_sabrist,
	)
	pouch = FALSE
	arms = list(
		"Galinha (pistol, 9mm)" = /obj/item/gun/ballistic/modern/action/pistol/offiseroluger,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/offiseroluger = list(/obj/item/ammo_box/magazine/modern/luger = 2),
	)

/datum/ww2_issue/mercenary_grenzelhofters
	classes = list(
		/datum/advclass/mercenary/grenzelhoft,
		/datum/advclass/mercenary/grenzelhoft/halberdier,
	)
	arms = list(
		"Springer (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

/datum/ww2_issue/mercenary_gronn
	classes = list(
		/datum/advclass/mercenary/gronn/warrior,
		/datum/advclass/mercenary/gronn/heavy,
	)
	arms = list(
		"Ark (lever-action rifle, .44)" = /obj/item/gun/ballistic/modern/action/rifle/leveraction,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/leveraction = list(/obj/item/ammo_box/modern/handful/leveraction = 3),
	)

/datum/ww2_issue/mercenary_aavniks
	classes = list(
		/datum/advclass/mercenary/steppesman,
	)
	arms = list(
		"Order (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/perserdun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 3),
	)

/datum/ww2_issue/mercenary_grudgebearers
	classes = list(
		/datum/advclass/mercenary/grudgebearer,
		/datum/advclass/mercenary/grudgebearer/soldier,
	)
	arms = list(
		"Hero (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/risvon,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/risvon = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/mercenary_oathmarked
	classes = list(
		/datum/advclass/mercenary/oathmarked,
		/datum/advclass/mercenary/oathmarked/executor,
	)
	arms = list(
		"Rattlesnake (one-shot rifle, .577)" = /obj/item/gun/ballistic/modern/action/rifle/rattlesnake,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/rattlesnake = list(/obj/item/ammo_box/modern/handful/rattlesnake = 3),
	)

/datum/ww2_issue/mercenary_routiers
	classes = list(
		/datum/advclass/mercenary/routier,
	)
	arms = list(
		"Eternal (shotgun, 12 gauge)" = /obj/item/gun/ballistic/modern/action/shotgun/eternal,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/shotgun/eternal = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot = 2, /obj/item/ammo_box/modern/handful/shotgun = 1),
	)

/datum/ww2_issue/mercenary_kazengites
	classes = list(
		/datum/advclass/mercenary/rumaclan,
		/datum/advclass/mercenary/rumaclan/sasu,
		/datum/advclass/mercenary/hangyaku,
		/datum/advclass/mercenary/chonin,
	)
	arms = list(
		"Trenchsweeper (two-handed pistol, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/pistol/broomhandle,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/pistol/broomhandle = list(/obj/item/ammo_box/modern/clip/broomhandle = 3),
	)

/datum/ww2_issue/mercenary_vaqueros
	classes = list(
		/datum/advclass/mercenary/vaquero,
	)
	pouch = FALSE
	arms = list(
		"Pace (revolver, .44)" = /obj/item/gun/ballistic/modern/revolver/pace,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/revolver/pace = list(/obj/item/ammo_box/modern/speedloader/magnum = 2),
	)

/datum/ww2_issue/mercenary_grenzel_marksman
	classes = list(
		/datum/advclass/mercenary/grenzelhoft/crossbowman,
	)
	arms = list(
		"Springer (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/springfield,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/springfield = list(/obj/item/ammo_box/modern/handful/rifle = 5),
	)

/datum/ww2_issue/mercenary_ferentian_rifleman
	classes = list(
		/datum/advclass/mercenary/ferentia/crossbowman,
	)
	arms = list(
		"Order (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/perserdun,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/perserdun = list(/obj/item/ammo_box/modern/handful/rifle = 4),
	)

/// Only for those who pick it in their class's own weapon menu, which sets ww2_issue_choice. Takes the place of their company's gun.
/datum/ww2_issue/choice

/datum/ww2_issue/choice/forlorn_rifleman
	arms = list(
		"Regal (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 5),
	)

/datum/ww2_issue/choice/routier_fusilier
	arms = list(
		"Regal (bolt-action rifle, 7.62mmR)" = /obj/item/gun/ballistic/modern/action/rifle/lebel,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/lebel = list(/obj/item/ammo_box/modern/handful/rifle = 4),
	)

/datum/ww2_issue/choice/crocs_rifleman
	arms = list(
		"Dragoon (suppressed semi-automatic rifle, 7.62 LP)" = /obj/item/gun/ballistic/modern/action/rifle/mondragon,
	)
	ammunition = list(
		/obj/item/gun/ballistic/modern/action/rifle/mondragon = list(/obj/item/ammo_box/modern/clip/mondragon = 3),
	)

/mob/living/carbon/human
	/// A /datum/ww2_issue picked in the class's own weapon menu, in place of the usual one.
	var/ww2_issue_choice
	/// Set once this person has been handed their role's gun.
	var/ww2_issued = FALSE
	/// TRUE until the class's own weapon menu has been answered. Set in /datum/outfit/job/roguetown/post_equip().
	var/ww2_loadout_pending = FALSE

/// Teaches the role's firearms skill, then hands over its gun. May wait on a menu.
/mob/living/carbon/human/proc/ww2_equip_role(datum/advclass/role_class)
	if(QDELETED(src) || !job)
		return
	var/stamped = !(job in GLOB.ww2_unstamped_jobs) && !(role_class?.type in GLOB.ww2_unstamped_classes)
	INVOKE_ASYNC(src, PROC_REF(ww2_stamp_old_guns), stamped)
	addtimer(CALLBACK(src, PROC_REF(explain_firearm_aversion)), 10 SECONDS)
	if(role_class?.type in GLOB.ww2_gunless_classes)
		return
	ww2_teach_firearms()
	if(length(role_class?.subclass_mage_aspects)) // mages have their spells
		return
	if(ww2_issued || !mind)
		return
	var/datum/ww2_issue/chosen
	for(var/issue_type in subtypesof(/datum/ww2_issue))
		var/datum/ww2_issue/issue = new issue_type
		if(role_class && (role_class.type in issue.classes))
			chosen = issue
			break
		if((job in issue.jobs) || (migrant_type in issue.migrant_roles))
			chosen = issue
	if(!chosen)
		return
	ww2_issued = TRUE
	// Some classes hand out their weapons in a menu of their own, seconds later, and delete whatever doesn't fit. Let them go first.
	while(ww2_loadout_pending)
		sleep(1 SECONDS)
		if(QDELETED(src))
			return
	ww2_teach_firearms() // that menu can teach archery too
	if(get_firearm_aversion()) // mages and pugilists, see firearm_aversion.dm
		return
	if(ww2_issue_choice)
		chosen = new ww2_issue_choice
	if(chosen.firearms_skill)
		adjust_skillrank_up_to(/datum/skill/combat/firearms, chosen.firearms_skill, TRUE)
	chosen.hand_over(src, stamped && !chosen.unstamped)

/// The black powder guns some classes come with are handed out by their own job files. Marks those too.
/mob/living/carbon/human/proc/ww2_stamp_old_guns(stamped)
	while(ww2_loadout_pending) // that menu can hand out a runelock
		sleep(1 SECONDS)
		if(QDELETED(src))
			return
	for(var/obj/item/gun/ballistic/old_gun in GetAllContents())
		if(!isnull(old_gun.crown_stamped))
			continue
		if(istype(old_gun, /obj/item/gun/ballistic/firearm) || istype(old_gun, /obj/item/gun/ballistic/revolver/rune))
			old_gun.set_crown_stamp(stamped)

/mob/living/carbon/human/proc/ww2_teach_firearms()
	var/level = GLOB.ww2_firearms_by_job[job]
	if(isnull(level))
		level = WW2_DEFAULT_FIREARMS
	if(level == SKILL_LEVEL_NONE)
		return
	var/archery = max(get_skill_level(/datum/skill/combat/bows), get_skill_level(/datum/skill/combat/crossbows))
	if(archery >= SKILL_LEVEL_JOURNEYMAN && (job in GLOB.ww2_marksman_guards))
		level = SKILL_LEVEL_EXPERT
	else if(archery >= SKILL_LEVEL_JOURNEYMAN)
		level = max(level, SKILL_LEVEL_JOURNEYMAN)
	adjust_skillrank_up_to(/datum/skill/combat/firearms, level, TRUE)

/datum/ww2_issue/proc/hand_over(mob/living/carbon/human/recipient, stamped = TRUE)
	var/choice = arms[1]
	if(length(arms) > 1)
		choice = input(recipient, "Choose your firearm.", "TAKE UP ARMS") as null|anything in arms
		if(!choice) // closed the menu, or disconnected
			choice = arms[1]
	if(QDELETED(recipient) || recipient.stat == DEAD)
		return
	var/turf/ground = get_turf(recipient)
	if(!ground)
		return
	recipient.ww2_shoulder_weapons() // so there is a hand free for the gun
	var/gun_type = arms[choice]
	var/obj/item/gun/ballistic/modern/firearm = new gun_type(ground)
	firearm.set_crown_stamp(stamped)
	recipient.ww2_stow(firearm)

	var/obj/item/storage/belt/rogue/pouch/ammo/ammo_pouch
	var/list/supplies = ammunition[gun_type]
	if(pouch && length(supplies))
		ammo_pouch = new(ground)
	for(var/supply_type in supplies)
		for(var/i in 1 to supplies[supply_type])
			var/obj/item/supply = new supply_type(ground)
			supply.set_crown_stamp(stamped)
			if(ammo_pouch && SEND_SIGNAL(ammo_pouch, COMSIG_TRY_STORAGE_INSERT, supply, null, TRUE))
				continue
			recipient.ww2_stow(supply)
	if(ammo_pouch)
		recipient.ww2_stow(ammo_pouch)

/// Moves the class's own weapons out of our hands and onto our back: into a strap or scabbard we are wearing, or straight into an empty back slot.
/mob/living/carbon/human/proc/ww2_shoulder_weapons()
	for(var/obj/item/rogueweapon/scabbard/sheath in held_items.Copy()) // so there is something to sheathe into
		if(!ww2_wear_on_hip(sheath))
			ww2_wear_on_back(sheath)
	for(var/obj/item/weapon in held_items.Copy())
		if(!ww2_is_class_weapon(weapon))
			continue
		if(!ww2_sheathe(weapon))
			ww2_wear_on_back(weapon)
	// Something in each hand still. One has to move for the gun.
	for(var/obj/item/weapon in held_items.Copy())
		if(get_empty_held_index_for_side(LEFT_HANDS) || get_empty_held_index_for_side(RIGHT_HANDS))
			return
		if(ww2_is_class_weapon(weapon) && !ww2_wear_on_hip(weapon))
			ww2_pack(weapon)

/mob/living/carbon/human/proc/ww2_is_class_weapon(obj/item/thing)
	if(istype(thing, /obj/item/rogueweapon/lordscepter) || istype(thing, /obj/item/rogueweapon/scabbard))
		return FALSE
	return istype(thing, /obj/item/rogueweapon) || istype(thing, /obj/item/gun)

/mob/living/carbon/human/proc/ww2_sheathe(obj/item/weapon)
	for(var/obj/item/rogueweapon/scabbard/sheath in list(backl, backr, beltl, beltr))
		var/datum/component/holster/holster = sheath.hol_comp
		if(!holster || holster.sheathed || !holster.weapon_check(src, weapon))
			continue
		if(!transferItemToLoc(weapon, sheath, TRUE))
			continue
		holster.sheathed = weapon
		holster.update_icon(src, src)
		return TRUE
	return FALSE

/// Only ever fills an empty slot, so it can't push out a satchel.
/mob/living/carbon/human/proc/ww2_wear_on_back(obj/item/thing)
	if(!(thing.slot_flags & (ITEM_SLOT_BACK)))
		return FALSE
	for(var/slot in list(SLOT_BACK_L, SLOT_BACK_R))
		if(equip_to_slot_if_possible(thing, slot, FALSE, TRUE, TRUE, TRUE, TRUE))
			return TRUE
	return FALSE

/mob/living/carbon/human/proc/ww2_wear_on_hip(obj/item/thing)
	if(!(thing.slot_flags & ITEM_SLOT_HIP))
		return FALSE
	for(var/slot in list(SLOT_BELT_L, SLOT_BELT_R))
		if(equip_to_slot_if_possible(thing, slot, FALSE, TRUE, TRUE, TRUE, TRUE))
			return TRUE
	return FALSE

/// Puts something wherever there is room: worn, then in a bag if it is small, then in hand. Only if all of that is full is it left at our feet.
/mob/living/carbon/human/proc/ww2_stow(obj/item/thing)
	if(ww2_wear_on_hip(thing) || ww2_wear_on_back(thing))
		return
	if(!istype(thing, /obj/item/gun) && ww2_pack(thing))
		return
	if(put_in_hands(thing, forced = TRUE)) // forced, as nobody can pick things up while still choosing a class
		return
	if(ww2_pack(thing))
		return
	to_chat(src, span_notice("I have no room for [thing]. It's at my feet."))

/mob/living/carbon/human/proc/ww2_pack(obj/item/thing)
	for(var/obj/item/bag in list(belt, backr, backl))
		if(SEND_SIGNAL(bag, COMSIG_TRY_STORAGE_INSERT, thing, null, TRUE))
			return TRUE
	return FALSE
