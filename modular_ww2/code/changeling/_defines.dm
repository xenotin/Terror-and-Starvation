// Changelings. Ported from tgstation (https://github.com/tgstation/tgstation) at 47938928, AGPL-3.0, code/modules/antagonists/changeling.

#define IS_CHANGELING(mob) (mob?.mind?.has_antag_datum(/datum/antagonist/changeling))

/// Given to every changeling for free.
#define CHANGELING_POWER_INNATE -1
/// Never listed in the Cellular Emporium.
#define CHANGELING_POWER_UNOBTAINABLE -2

/// Changelings, and the people they absorbed, hear the hivemind.
#define TRAIT_CHANGELING_HIVEMIND "changeling_hivemind"

#define CHANGELING_ACTION_ICON 'modular_ww2/icons/changeling/actions.dmi'
#define CHANGELING_ITEM_ICON 'modular_ww2/icons/changeling/changeling.dmi'
#define CHANGELING_WORN_ICON 'modular_ww2/icons/changeling/worn.dmi'

/// tgstation's chitin stops 40% of melee hits, about what iron plate does here.
#define ARMOR_CHITIN ARMOR_PLATE
/// Clothes that are really a changeling's own flesh.
#define TRAIT_CHANGELING_FLESH "changeling_flesh"
#define ORGAN_SLOT_CHANGELING_EGG "changeling_egg"
