// What each role is called. The court keeps its regal names, and everyone under it goes by something from the Great War.
// Only what people read is changed. Underneath a Grenadier is still a "Man at Arms", so bans, preferences, pay and doors work as before.
// To rename a role, edit this list. A map can still give a role a name of its own with title_adjust.
// Mercenary companies are named in their own files, in code/modules/jobs/job_types/roguetown/mercenaries/classes.

/// Job title = its new name, or list(new name, name for women).
GLOBAL_LIST_INIT(ww2_role_names, list(
	// Court
	"Hand" = list("Lord Chancellor", "Lady Chancellor"),
	"Marshal" = "Field Marshal",
	"Steward" = list("Lord Treasurer", "Lady Treasurer"),
	"Councillor" = "Minister",
	"Seneschal" = "Majordomo",
	"Servant" = list("Footman", "Housemaid"),
	"Head Physician" = "Surgeon-General",
	"Apothecary" = "Field Medic",
	// Keep garrison
	"Knight Captain" = "Knight-Colonel",
	"Knight" = "Knight-Lieutenant",
	"Squire" = "Officer Cadet",
	"Sergeant" = "Sergeant-Major",
	"Man at Arms" = "Grenadier",
	"Rookie" = "Conscript",
	"Veteran" = "Old Contemptible",
	"Dungeoneer" = "Gaoler",
	// Town and frontier
	"Watch Captain" = "Gendarme Captain",
	"City Guard" = "Gendarme",
	"Master Warden" = "Jägermeister",
	"Warden" = "Jäger",
	"Vanguard" = "Trench Raider",
	// Church and Inquisition
	"Acolyte" = "Field Chaplain",
	"Templar" = "Chaplain-Militant",
	"Orthodoxist" = "Inquisition Agent",
	// Townsfolk
	"Merchant" = "Quartermaster",
	"Shophand" = "Shop Clerk",
	"Guildmaster" = list("Foreman", "Forewoman"),
	"Guildsman" = "Machinist",
	"Guild Apprentice" = "Apprentice Machinist",
	"Town Crier" = list("Newspaperman", "Newspaperwoman"),
	"Innkeeper" = "Publican",
	"Tapster" = "Barkeep",
	"Soilson" = "Farmhand",
	"Towner" = "Civilian",
	"Vagabond" = "War Orphan",
	// Outsiders
	"Mercenary" = "Legionnaire",
	"Adventurer" = "Irregular",
	"Bandit" = "Partisan",
	"Wretch" = "Outlaw",
	"Court Agent" = "Secret Service",
	"Assassin" = "Saboteur",
))

/// Runs once for every job, before the map has its say.
/datum/job/proc/take_ww2_name()
	var/new_name = GLOB.ww2_role_names[title]
	if(!new_name)
		return
	if(islist(new_name))
		display_title = new_name[1]
		f_title = new_name[2]
		return
	display_title = new_name
	f_title = null

/// The name to show for a job title. Anything that isn't a job is returned as it is.
/proc/shown_role_name(job_title)
	if(!job_title)
		return job_title
	var/datum/job/role = SSjob.GetJob(job_title)
	return role?.display_title || job_title
