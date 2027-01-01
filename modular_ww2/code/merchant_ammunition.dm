// What the GOLDFACE charges for ammunition, sold one clip, magazine or handful at a time.
// Each price rolls up to 10% up or down every round. The shops then add their own markup, see tax_stamp.dm.
// The Hoardmaster uses the same prices, in hoard.dm. Change both together.

/datum/supply_pack/rogue/ww2_ammunition
	group = "Ammunition"
	crate_name = "merchant guild's crate"
	crate_type = /obj/structure/closet/crate/chest/merchant
	not_in_public = TRUE

/datum/supply_pack/rogue/ww2_ammunition/pistol_clip
	name = "Pistol Clip, 9mm (7)"
	cost = 10
	contains = list(/obj/item/ammo_box/modern/clip/pistol)

/datum/supply_pack/rogue/ww2_ammunition/jackal
	name = "Jackal Magazine, .22 LR (7)"
	cost = 10
	contains = list(/obj/item/ammo_box/magazine/modern/jackal)

/datum/supply_pack/rogue/ww2_ammunition/fury
	name = "Fury Magazine, .45 ACP (7)"
	cost = 16
	contains = list(/obj/item/ammo_box/magazine/modern/fury)

/datum/supply_pack/rogue/ww2_ammunition/luger
	name = "KRL Magazine, 9mm (9)"
	cost = 14
	contains = list(/obj/item/ammo_box/magazine/modern/luger)

/datum/supply_pack/rogue/ww2_ammunition/cfmag
	name = "Certain Fury Magazine, .45 ACP (15)"
	cost = 26
	contains = list(/obj/item/ammo_box/magazine/modern/cfmag)

/datum/supply_pack/rogue/ww2_ammunition/mercy_handful
	name = "Mercy Handful, .22 LR (7)"
	cost = 8
	contains = list(/obj/item/ammo_box/modern/handful/mercy)

/datum/supply_pack/rogue/ww2_ammunition/snub
	name = "Snubnose Speedloader, .380 (6)"
	cost = 13
	contains = list(/obj/item/ammo_box/modern/speedloader/snub)

/datum/supply_pack/rogue/ww2_ammunition/magnum
	name = "Revolver Speedloader, .44 (6)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/speedloader/magnum)

/datum/supply_pack/rogue/ww2_ammunition/judge_handful
	name = "Judge Handful, .45 LC (6)"
	cost = 14
	contains = list(/obj/item/ammo_box/modern/handful/judge)

/datum/supply_pack/rogue/ww2_ammunition/rifle_handful
	name = "Rifle Handful, 7.62mmR (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/rifle)

/datum/supply_pack/rogue/ww2_ammunition/broomhandle_clip
	name = "Trenchsweeper Clip, 7.62mmR (5)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/clip/broomhandle)

/datum/supply_pack/rogue/ww2_ammunition/reaper_clip
	name = "Reaper Clip, 7.62mmR (5)"
	cost = 18
	contains = list(/obj/item/ammo_box/modern/clip/reaper)

/datum/supply_pack/rogue/ww2_ammunition/riflelp_handful
	name = "Low Powder Handful, 7.62 LP (5)"
	cost = 13
	contains = list(/obj/item/ammo_box/modern/handful/riflelp)

/datum/supply_pack/rogue/ww2_ammunition/mondragon_clip
	name = "Dragoon Clip, 7.62 LP (5)"
	cost = 17
	contains = list(/obj/item/ammo_box/modern/clip/mondragon)

/datum/supply_pack/rogue/ww2_ammunition/leveraction_handful
	name = "Lever Action Handful, .44 (7)"
	cost = 16
	contains = list(/obj/item/ammo_box/modern/handful/leveraction)

/datum/supply_pack/rogue/ww2_ammunition/rattlesnake_handful
	name = "Rattlesnake Handful, .577 (3)"
	cost = 20
	contains = list(/obj/item/ammo_box/modern/handful/rattlesnake)

/datum/supply_pack/rogue/ww2_ammunition/amr
	name = "Patience Box, .50 (5)"
	cost = 45
	contains = list(/obj/item/ammo_box/modern/carton/amr)

/datum/supply_pack/rogue/ww2_ammunition/lewis
	name = "Leonard Ammo Pan, .30 (97)"
	cost = 63
	contains = list(/obj/item/ammo_box/magazine/modern/lewis)

/datum/supply_pack/rogue/ww2_ammunition/dp47
	name = "Redeemer Ammo Pan, 7.62 LP (48)"
	cost = 50
	contains = list(/obj/item/ammo_box/magazine/modern/dp47)

/datum/supply_pack/rogue/ww2_ammunition/buckshot_handful
	name = "Buckshot Handful, 12 gauge (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/shotgun/buckshot)

/datum/supply_pack/rogue/ww2_ammunition/shotgun_handful
	name = "Slug Handful, 12 gauge (5)"
	cost = 15
	contains = list(/obj/item/ammo_box/modern/handful/shotgun)

// ---------- Whole boxes, a tenth cheaper than buying the same ammunition loose

/obj/item/storage/belt/rogue/pouch/ammo/box/pistol_clip
	name = "ammo box (Pistol Clip, 9mm)"
	packed_type = /obj/item/ammo_box/modern/clip/pistol
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_pistol_clip
	name = "Box of 10: Pistol Clip, 9mm (7)"
	cost = 90
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/pistol_clip)

/obj/item/storage/belt/rogue/pouch/ammo/box/jackal
	name = "ammo box (Jackal Magazine, .22 LR)"
	packed_type = /obj/item/ammo_box/magazine/modern/jackal
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_jackal
	name = "Box of 8: Jackal Magazine, .22 LR (7)"
	cost = 72
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/jackal)

/obj/item/storage/belt/rogue/pouch/ammo/box/fury
	name = "ammo box (Fury Magazine, .45 ACP)"
	packed_type = /obj/item/ammo_box/magazine/modern/fury
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_fury
	name = "Box of 8: Fury Magazine, .45 ACP (7)"
	cost = 115
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/fury)

/obj/item/storage/belt/rogue/pouch/ammo/box/luger
	name = "ammo box (KRL Magazine, 9mm)"
	packed_type = /obj/item/ammo_box/magazine/modern/luger
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_luger
	name = "Box of 8: KRL Magazine, 9mm (9)"
	cost = 101
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/luger)

/obj/item/storage/belt/rogue/pouch/ammo/box/cfmag
	name = "ammo box (Certain Fury Magazine, .45 ACP)"
	packed_type = /obj/item/ammo_box/magazine/modern/cfmag
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_cfmag
	name = "Box of 8: Certain Fury Magazine, .45 ACP (15)"
	cost = 187
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/cfmag)

/obj/item/storage/belt/rogue/pouch/ammo/box/mercy_handful
	name = "ammo box (Mercy Handful, .22 LR)"
	packed_type = /obj/item/ammo_box/modern/handful/mercy
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_mercy_handful
	name = "Box of 10: Mercy Handful, .22 LR (7)"
	cost = 72
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/mercy_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/snub
	name = "ammo box (Snubnose Speedloader, .380)"
	packed_type = /obj/item/ammo_box/modern/speedloader/snub
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_snub
	name = "Box of 8: Snubnose Speedloader, .380 (6)"
	cost = 94
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/snub)

/obj/item/storage/belt/rogue/pouch/ammo/box/magnum
	name = "ammo box (Revolver Speedloader, .44)"
	packed_type = /obj/item/ammo_box/modern/speedloader/magnum
	packed_amount = 8

/datum/supply_pack/rogue/ww2_ammunition/box_magnum
	name = "Box of 8: Revolver Speedloader, .44 (6)"
	cost = 130
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/magnum)

/obj/item/storage/belt/rogue/pouch/ammo/box/judge_handful
	name = "ammo box (Judge Handful, .45 LC)"
	packed_type = /obj/item/ammo_box/modern/handful/judge
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_judge_handful
	name = "Box of 10: Judge Handful, .45 LC (6)"
	cost = 126
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/judge_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/rifle_handful
	name = "ammo box (Rifle Handful, 7.62mmR)"
	packed_type = /obj/item/ammo_box/modern/handful/rifle
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_rifle_handful
	name = "Box of 10: Rifle Handful, 7.62mmR (5)"
	cost = 135
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/rifle_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/broomhandle_clip
	name = "ammo box (Trenchsweeper Clip, 7.62mmR)"
	packed_type = /obj/item/ammo_box/modern/clip/broomhandle
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_broomhandle_clip
	name = "Box of 10: Trenchsweeper Clip, 7.62mmR (5)"
	cost = 162
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/broomhandle_clip)

/obj/item/storage/belt/rogue/pouch/ammo/box/reaper_clip
	name = "ammo box (Reaper Clip, 7.62mmR)"
	packed_type = /obj/item/ammo_box/modern/clip/reaper
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_reaper_clip
	name = "Box of 10: Reaper Clip, 7.62mmR (5)"
	cost = 162
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/reaper_clip)

/obj/item/storage/belt/rogue/pouch/ammo/box/riflelp_handful
	name = "ammo box (Low Powder Handful, 7.62 LP)"
	packed_type = /obj/item/ammo_box/modern/handful/riflelp
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_riflelp_handful
	name = "Box of 10: Low Powder Handful, 7.62 LP (5)"
	cost = 117
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/riflelp_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/mondragon_clip
	name = "ammo box (Dragoon Clip, 7.62 LP)"
	packed_type = /obj/item/ammo_box/modern/clip/mondragon
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_mondragon_clip
	name = "Box of 10: Dragoon Clip, 7.62 LP (5)"
	cost = 153
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/mondragon_clip)

/obj/item/storage/belt/rogue/pouch/ammo/box/leveraction_handful
	name = "ammo box (Lever Action Handful, .44)"
	packed_type = /obj/item/ammo_box/modern/handful/leveraction
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_leveraction_handful
	name = "Box of 10: Lever Action Handful, .44 (7)"
	cost = 144
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/leveraction_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/rattlesnake_handful
	name = "ammo box (Rattlesnake Handful, .577)"
	packed_type = /obj/item/ammo_box/modern/handful/rattlesnake
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_rattlesnake_handful
	name = "Box of 10: Rattlesnake Handful, .577 (3)"
	cost = 180
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/rattlesnake_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/amr
	name = "ammo box (Patience Box, .50)"
	packed_type = /obj/item/ammo_box/modern/carton/amr
	packed_amount = 5

/datum/supply_pack/rogue/ww2_ammunition/box_amr
	name = "Box of 5: Patience Box, .50 (5)"
	cost = 202
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/amr)

/obj/item/storage/belt/rogue/pouch/ammo/box/lewis
	name = "ammo box (Leonard Ammo Pan, .30)"
	packed_type = /obj/item/ammo_box/magazine/modern/lewis
	packed_amount = 4

/datum/supply_pack/rogue/ww2_ammunition/box_lewis
	name = "Box of 4: Leonard Ammo Pan, .30 (97)"
	cost = 227
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/lewis)

/obj/item/storage/belt/rogue/pouch/ammo/box/dp47
	name = "ammo box (Redeemer Ammo Pan, 7.62 LP)"
	packed_type = /obj/item/ammo_box/magazine/modern/dp47
	packed_amount = 6

/datum/supply_pack/rogue/ww2_ammunition/box_dp47
	name = "Box of 6: Redeemer Ammo Pan, 7.62 LP (48)"
	cost = 270
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/dp47)

/obj/item/storage/belt/rogue/pouch/ammo/box/buckshot_handful
	name = "ammo box (Buckshot Handful, 12 gauge)"
	packed_type = /obj/item/ammo_box/modern/handful/shotgun/buckshot
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_buckshot_handful
	name = "Box of 10: Buckshot Handful, 12 gauge (5)"
	cost = 135
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/buckshot_handful)

/obj/item/storage/belt/rogue/pouch/ammo/box/shotgun_handful
	name = "ammo box (Slug Handful, 12 gauge)"
	packed_type = /obj/item/ammo_box/modern/handful/shotgun
	packed_amount = 10

/datum/supply_pack/rogue/ww2_ammunition/box_shotgun_handful
	name = "Box of 10: Slug Handful, 12 gauge (5)"
	cost = 135
	contains = list(/obj/item/storage/belt/rogue/pouch/ammo/box/shotgun_handful)
