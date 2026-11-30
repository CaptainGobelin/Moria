extends Node

# Damage types
const DMG_SLASH = 0
const DMG_BLUNT = 1
const DMG_FIRE = 2
const DMG_POISON = 3
const DMG_RADIANT = 4
const DMG_MAGIC = 5
const DMG_ICE = 6
const DMG_LIGHTNING = 7
const DMG_COLORS = [
	Colors.white,
	Colors.white,
	Colors.red,
	Colors.green,
	Colors.yellow,
	Colors.purple,
	Colors.cyan,
	Colors.yellow
]
const DMG_NAMES = [
	"slashing", "bludgeoning", "fire", "poison",
	"radiant", "magic", "cold", "shock"
]

# Saving throw
const SAVING_BASE = 4

# Projectiles
const PROJ_COLOR = 0
const PROJ_TYPE = 1
const PROJ_PURPLE_S = [Colors.purple, 0]
const PROJ_PURPLE_R = [Colors.purple, 9]
const PROJ_RED_L = [Colors.red, 12]
const PROJ_RED_R = [Colors.red, 9]
const PROJ_WHITE_S = [Colors.white, 0]
const PROJ_WHITE_LONG = [Colors.white, 3]
const PROJ_WHITE_M = [Colors.white, 6]
const PROJ_WHITE_NET = [Colors.white, 21]
const PROJ_WHITE_R = [Colors.white, 9]
const PROJ_GREEN_M = [Colors.green, 6]
const PROJ_GREEN_R = [Colors.green, 9]
const PROJ_CYAN_ZAP = [Colors.cyan, 18]

# Feats
const FEAT_FIGHTER = 0
const FEAT_THIEF = 1
const FEAT_MAGE = 2
const FEAT_CLERIC = 3
const FEAT_PALADIN = 4
const FEAT_BARD = 5
const FEAT_DRUID = 6
const FEAT_RANGER = 7
const FEAT_ABJURER = 8
const FEAT_CONJURER = 9
const FEAT_DIVINER = 10
const FEAT_ENCHANTER = 11
const FEAT_SPHERE_WAR = 12
const FEAT_SPHERE_ASTRAL = 13
const FEAT_SPHERE_LAW = 14
const FEAT_ENDURANT = 100
const FEAT_TRAP_SPECIALIST = 101
const FEAT_PYROMANCER = 102
const FEAT_ARCANE_INITIATE = 104
const FEAT_DIVINE_SERVANT = 105
const FEAT_GREAT_MEMORY = 106
const FEAT_INVOKER = 107
const FEAT_TOUGH = 108
const FEAT_SHIELD_MASTER = 109
const FEAT_SAVAGE_ATTACKER = 110
const FEAT_THROWER = 111
const FEAT_SCROLL_EXPERT = 112
const FEAT_FIERCE = 113
const FEAT_RIPOSTE = 114
const FEAT_SKILLED = 200
const FEAT_SKILLED_COMBAT = 201
const FEAT_SKILLED_ARMOR = 202
const FEAT_SKILLED_EVOCATION = 203
const FEAT_SKILLED_ENCHANTMENT = 204
const FEAT_SKILLED_DIVINATION = 205
const FEAT_SKILLED_ABJURATION = 206
const FEAT_SKILLED_CONJURATION = 207
const FEAT_SKILLED_PHYSICS = 208
const FEAT_SKILLED_WILLPOWER = 209
const FEAT_SKILLED_PERCEPTION = 210
const FEAT_SKILLED_THIEVERY = 211

# Spells
const SP_MAGIC_MISSILE = 0
const SP_ELECTRIC_GRASP = 1
const SP_HEAL = 2
const SP_SMITE = 3
const SP_FIREBOLT = 4
const SP_BURN_HANDS = 5
const SP_LIGHT_BOLT = 6
const SP_REPEL_EVIL = 7
const SP_CURE_WOUNDS = 8
const SP_FROST_NOVA = 9
const SP_FIREBALL = 10

const SP_SLEEP = 15
const SP_UNLOCK = 16
const SP_BLESS = 17
const SP_COMMAND = 18
const SP_LIGHT = 19
const SP_NEGATE_ENER = 20
const SP_MIRROR_IMAGES = 21
const SP_HOLY_BLADE = 22
const SP_CURSE = 23
const SP_FIRE_BLADE = 24

const SP_BLIND = 30
const SP_MIND_SPIKE = 31
const SP_DETECT_EVIL = 32
const SP_REVEAL_TRAPS = 33
const SP_LOCATE_OBJECTS = 34
const SP_REVEAL_WEAK = 35
const SP_REVEAL_HIDDEN = 36
const SP_BLINK = 37
const SP_TRUE_STRIKE = 38
const SP_FUMBLE = 39

const SP_SHIELD = 45
const SP_MAGE_ARMOR = 46
const SP_ARMOR_OF_FAITH = 47
const SP_PROTECTION_FROM_EVIL = 48
const SP_SANCTUARY = 49
const SP_REPEL_MISS = 50
const SP_FLAMESKIN = 51
const SP_FREED_MOVE = 52
const SP_PROTECT_POISON = 53
const SP_PROTECT_FIRE = 54

const SP_ACID_SPLASH = 60
const SP_CONJURE_ANIMAL = 61
const SP_SPIRITUAL_HAMMER = 62
const SP_LESSER_AQUIREMENT = 63
const SP_STONE_MUD = 64
const SP_POISON_CLOUD = 65
const SP_GUADRIAN_SPIRITS = 66
const SP_ANIMATE_SKELETONS = 67

const SP_TH_FIREBOMB = 100
const SP_TH_HOLY = 101
const SP_TH_SLEEP = 102

const SP_ZOMBIE_SCREAM = 200
const SP_SNAKE_CONSTRICT = 201
const SP_SPIDER_BITE = 202
const SP_LEECH_BITE = 203

const SP_TROLL_NET = 300
const SP_TROLL_RAGE = 301
const SP_TROLL_STUN = 302
const SP_TROLL_SUMMON = 303

# Skills
const SK_COMBAT = 0
const SK_ARMOR = 1
const SK_EVOC = 2
const SK_ENCH = 3
const SK_DIV = 4
const SK_ABJ = 5
const SK_CONJ = 6
const SK_PHY = 7
const SK_WIL = 8
const SK_PER = 9
const SK_THI = 10

const skillDescriptions = {
	SK_COMBAT: [
		"Combat skill improves your accuracy when fighting and allows you to wield more powerful weapons and shields.",
		"+1 to hit",
		"Unlock simple weapons",
		"+1 to hit",
		"Unlock advanced weapons",
		"+1 to hit"
	],
	SK_ARMOR: [
		"Armor skill allows you to wear more protective amor and helmets.",
		"Unlock padded armors",
		"Unlock leather armors",
		"Unlock scale armors",
		"Unlock plate armors",
		"Unlock full plate armors"
	],
	SK_EVOC: [
		"Evocation spells are offensive or healing spells.",
		"Learn a level 1 spell",
		"Spells improve to rank 2",
		"Learn a level 2 spell",
		"Spells improve to rank 3",
		"Learn a level 3 spell"
	],
	SK_ENCH: [
		"Enchantment spells bend reality to impair enemies or improve your capacities.",
		"Learn a level 1 spell",
		"Spells improve to rank 2",
		"Learn a level 2 spell",
		"Spells improve to rank 3",
		"Learn a level 3 spell"
	],
	SK_DIV: [
		"Divination spells reveal the unknown and disturbe your enemies' minds.",
		"Learn a level 1 spell",
		"Spells improve to rank 2",
		"Learn a level 2 spell",
		"Spells improve to rank 3",
		"Learn a level 3 spell"
	],
	SK_ABJ: [
		"Abjuration seplls protect you against attacks and spells.",
		"Learn a level 1 spell",
		"Spells improve to rank 2",
		"Learn a level 2 spell",
		"Spells improve to rank 3",
		"Learn a level 3 spell"
	],
	SK_CONJ: [
		"Conjuration spells summon servants, items and elements to harm your enemies.",
		"Learn a level 1 spell",
		"Spells improve to rank 2",
		"Learn a level 2 spell",
		"Spells improve to rank 3",
		"Learn a level 3 spell"
	],
	SK_PHY: [
		"Physics skill improves your resistance to attacks and spells.",
		"+1 to PHY save rolls",
		"+2 HP/level, * rPoison",
		"+1 to PHY save rolls",
		"Potion effect +50%, * rFire",
		"+1 to PHY save rolls"
	],
	SK_WIL: [
		"Willpower skill sharpens your mind against mental attacks and improves your spells.",
		"+1 to WIL save rolls",
		"Immune to sleep\n      +1 to your spell DC",
		"+1 to WIL save rolls",
		"Immune to terror\n      +1 to your spell DC",
		"+1 to WIL save rolls"
	],
	SK_PER: [
		"Perception skill allows you to detect traps, secret doors and treasures.",
		"+1 to perception rolls",
		"15% chance of better loot",
		"+1 to perception rolls",
		"30% chance of better loot",
		"+1 to perception rolls"
	],
	SK_THI: [
		"Thievery skill allows you to bargain with merchant and pick locks.",
		"+1 to lockpick rolls\n      -15% merchant prices",
		"+1 to lockpick rolls\n      +1 to save rolls against traps",
		"+1 to lockpick rolls\n      -15% merchant prices",
		"+1 to lockpick rolls\n      +1 to save rolls against traps",
		"+1 to lockpick rolls\n      -15% merchant prices"
	]
}

# Level caps
const lvlCaps = [0, 30, 50, 75, 110, 150, 200, 275]
const skpGains = [0, 0, 2, 1, 2, 1, 2, 1, 2]
const ftpGains = [0, 0, 0, 1, 0, 1, 0, 1, 0]

# Fatigue
const FA_INITIAL = 1000
const FA_FIGHT_COST = 4
const FA_SPELL_COST = 10
const FA_SEARCH_COST = 2

# Classes
const CL_FIGHTER = 0
const CL_THIEF = 1
const CL_MAGE = 2
const CL_CLERIC = 3
const CL_PALADIN = 4
const CL_BARD = 5
const CL_DRUID = 6
const CL_RANGER = 7

const CL_NAME = 0
const CL_HP = 1
const CL_HPLVL = 2
const CL_SK = 3
const CL_SKMAS = 4
const CL_LIST = 5

# Spell lists
const SP_LIST_ARCANE = 0
const SP_LIST_DIVINE = 1
const SP_LIST_NATURE = 2

const classes = {
	#								C  A  E  E  D  A  C  P  W  P  T    C  A  E  E  D  A  C  P  W  P  T
	CL_FIGHTER: ["Fighter", 10, 5, [2, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0], [2, 2, 0, 0, 0, 0, 0, 2, 1, 1, 1], SP_LIST_ARCANE],
	CL_THIEF: 	["Thief", 	 8, 4, [1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 1], [2, 1, 0, 0, 0, 0, 0, 1, 1, 2, 2], SP_LIST_ARCANE],
	CL_MAGE: 	["Mage", 	 6, 3, [0, 0, 1, 0, 0, 0, 0, 0, 1, 1, 0], [0, 0, 2,-1,-1,-1,-1, 0, 2, 1, 0], SP_LIST_ARCANE],
	CL_CLERIC: 	["Cleric", 	 8, 4, [0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0], [0, 1, 2,-1,-1,-1,-1, 1, 2, 0, 0], SP_LIST_DIVINE],
	CL_PALADIN: ["Paladin", 10, 5, [1, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0], [2, 2, 1, 0, 0, 1, 0, 1, 2, 0, 0], SP_LIST_DIVINE],
	CL_BARD:	["Bard", 	 8, 4, [1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 2], [1, 1, 0, 2, 1, 0, 0, 0, 2, 0, 2], SP_LIST_ARCANE],
	CL_DRUID:	["Druid", 	 8, 4, [0, 0, 1, 0, 0, 0, 1, 1, 0, 1, 0], [0, 1, 1, 0, 1, 2, 2, 1, 0, 2, 0], SP_LIST_NATURE],
	CL_RANGER: 	["Ranger", 	10, 5, [1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 0], [2, 1, 0, 0, 1, 0, 0, 2, 0, 2, 1], SP_LIST_NATURE],
}

func classesReader():
	var classesCsv = Utils.csvToDict("CLASSES.csv")
	for idx in classesCsv.keys():
		if classes.has(idx):
			classes[idx][CL_HP] = classesCsv[idx]["HP"]
			classes[idx][CL_HPLVL] = int(classesCsv[idx]["HP"]/2)
			classes[idx][CL_SKMAS][SK_COMBAT] = classesCsv[idx]["Combat"]
			classes[idx][CL_SKMAS][SK_ARMOR] = classesCsv[idx]["Armor"]
			classes[idx][CL_SKMAS][SK_PHY] = classesCsv[idx]["Physics"]
			classes[idx][CL_SKMAS][SK_WIL] = classesCsv[idx]["Willpower"]
			classes[idx][CL_SKMAS][SK_PER] = classesCsv[idx]["Perception"]
			classes[idx][CL_SKMAS][SK_THI] = classesCsv[idx]["Thievery"]
			classes[idx][CL_SKMAS][SK_ENCH] = classesCsv[idx]["Enchantment"]
			classes[idx][CL_SKMAS][SK_EVOC] = classesCsv[idx]["Evocation"]
			classes[idx][CL_SKMAS][SK_ABJ] = classesCsv[idx]["Abjuration"]
			classes[idx][CL_SKMAS][SK_DIV] = classesCsv[idx]["Divination"]
			classes[idx][CL_SKMAS][SK_CONJ] = classesCsv[idx]["Conjuration"]

# Monsters
const MO_SKELETON = 0
const MO_GIANT_BAT = 1
const MO_GIANT_SNAKE = 2
const MO_GIANT_LEECH = 3
const MO_LESSER_SKELETON = 4
const MO_GOBLIN = 5
const MO_SPIDER = 6
const MO_SHAMAN_GOBLIN = 7
const MO_ZOMBIE = 8
const MO_BO_TROLL = 500
const MO_BO_LICH = 501
const MO_BO_SPIDER_QUEEN = 502
const MO_BO_DRAGON = 503
const MO_BO_DEMON = 504
const MO_SUM_WOLF = 900
const MO_SUM_HAMMER = 901 #902 903 reserved also
const MO_SUM_SKELETON = 904
const MO_SUM_ARCHER_SKELETON = 905
const MO_DUMMY = 1000
const MO_DUMMY_SUPER = 1001
const MO_DUMMY_WEAK = 1002

const MO_NAME = 0
const MO_HP = 1
const MO_HIT = 2
const MO_DMG = 3
const MO_CA = 4
const MO_PROT = 5
const MO_SPRITE = 6
const MO_XP = 7
const MO_MOVE = 8
const MO_CASTER_LVL = 9
const MO_WIL = 10
const MO_PHY = 11
const MO_CR = 12
const MO_ACTIONS = 13
const ACT_THROW = 0
const ACT_SPELL = 1
const ACT_BUFF = 2
const ACT_DEBUFF = 3
const ACT_HEAL = 4
const ACT_ABILITY = 5
const ACT_ID = 0
const ACT_TYPE = 1
const ACT_SUBTYPE = 2
const ACT_SUBTYPE_POTION = 0
const ACT_SUBTYPE_SPELL = 1
const ACT_SUBTYPE_ABILITY = 2
const ACT_COUNT = 3
const ACT_COUNT_UNILIMITED = 999
const monsters = {
	# MONSTERS
	MO_SKELETON: [
		#Name HP Hit Dmg
		"Skeleton", 6, 0, Vector3(1, 4, 0),
		#AC Prot Sprite XP MOVE
		3, 1, 2, 4, true,
		#CasterLvl WIL PHY CR
		1, 0, 0, 1,
		[
			[0, ACT_THROW, null, 2],
			[SP_BLESS, ACT_BUFF, ACT_SUBTYPE_SPELL, 1],
			[SP_FIREBOLT, ACT_SPELL, ACT_SUBTYPE_SPELL, 5],
			[SP_HEAL, ACT_HEAL, ACT_SUBTYPE_SPELL, 5],
		]
	],
	MO_GIANT_BAT: [
		"Giant bat", 4, -1, Vector3(1, 1, 0),
		3, 0, 8, 4, true,
		1, 0, 0, 1,
		[]
	],
	MO_GIANT_SNAKE: [
		"Giant snake", 4, -1, Vector3(1, 1, 0),
		3, 0, 29, 4, true,
		1, 0, 0, 1,
		[
			[SP_SNAKE_CONSTRICT, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED]
		]
	],
	MO_GIANT_LEECH: [
		"Giant leech", 4, -1, Vector3(1, 1, 0),
		3, 0, 25, 4, true,
		1, 0, 0, 2,
		[
			[SP_LEECH_BITE, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED]
		]
	],
	MO_LESSER_SKELETON: [
		"Lesser skeleton", 4, -1, Vector3(1, 1, 0),
		3, 0, 30, 4, true,
		1, 0, 0, 2,
		[]
	],
	MO_GOBLIN: [
		"Goblin", 4, -1, Vector3(1, 1, 0),
		3, 0, 1, 4, true,
		1, 0, 0, 3,
		[]
	],
	MO_SPIDER: [
		"Spider", 4, -1, Vector3(1, 1, 0),
		3, 0, 3, 4, true,
		1, 0, 0, 4,
		[
			[SP_SPIDER_BITE, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED]
		]
	],
	MO_SHAMAN_GOBLIN: [
		"Shaman goblin", 4, -1, Vector3(1, 1, 0),
		3, 0, 5, 4, true,
		1, 0, 0, 5,
		[]
	],
	MO_ZOMBIE: [
		"Zombie", 4, -1, Vector3(1, 1, 0),
		3, 0, 22, 4, true,
		1, 0, 0, 5,
		[
			[SP_ZOMBIE_SCREAM, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED]
		]
	],
	# BOSSES
	MO_BO_TROLL: [
		#Name HP Hit Dmg
		"Cavern Troll", 40, 1, Vector3(1, 8, 0),
		#AC Prot Sprite XP MOVE
		4, 2, 12, 400, true,
		#CasterLvl WIL PHY CR
		0, 0, 1, 30,
		[
#			[SP_TROLL_NET, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED],
			[SP_TROLL_STUN, ACT_ABILITY, ACT_SUBTYPE_ABILITY, ACT_COUNT_UNILIMITED],
		]
	],
	# SUMMONS
	MO_SUM_WOLF: [
		"Conjured wolf", 10, 0, Vector3(1, 6, 0),
		2, 0, 24, 0, true,
		1, 0, 0, 1,
		[]
	],
	MO_SUM_HAMMER: [
		"Spiritual hammer", 4, 1, Vector3(1, 4, 0),
		4, 2, 28, 0, true,
		1, 0, 0, 1,
		[]
	],
	MO_SUM_HAMMER+1: [
		"Spiritual hammer II", 4, 1, Vector3(1, 4, 0),
		4, 2, 28, 0, true,
		1, 0, 0, 1,
		[]
	],
	MO_SUM_HAMMER+2: [
		"Spiritual hammer III", 4, 1, Vector3(1, 4, 0),
		4, 2, 28, 0, true,
		1, 0, 0, 1,
		[]
	],
	MO_SUM_SKELETON: [
		"Animated skeleton", 4, -1, Vector3(1, 1, 0),
		3, 0, 2, 4, true,
		1, 0, 0, 2,
		[]
	],
	MO_SUM_ARCHER_SKELETON: [
		"Animated archer", 4, -1, Vector3(1, 1, 0),
		3, 0, 6, 4, true,
		1, 0, 0, 2,
		[[0, ACT_THROW, null, 2000]]
	],
	# DEBUG
	MO_DUMMY: [
		"Dummy target", 1, 0, Vector3(1, 1, 0),
		2, 1, 1, 10, false,
		1, 0, 0, 1,
		[]
	],
	MO_DUMMY_SUPER: [
		"Super target", 100, 0, Vector3(1, 1, 0),
		2, 1, 1, 10, false,
		1, 100, 100, 1,
		[]
	],
	MO_DUMMY_WEAK: [
		"Weak target", 100, 0, Vector3(1, 1, 0),
		2, 1, 1, 10, false,
		1, -100, -100, 1,
		[]
	],
}

const TAG_EVIL = 0
const TAG_UNDEAD = 1
const TAG_GOBLIN = 2
const TAG_ANIMAL = 3
const TAG_ANIMATED = 4
const TAG_MAGICAL = 5
const TAG_DEMON = 6
const TAG_SUMMONED = 7
const TAG_BOSS = 8

const monsterTags = {
	MO_GIANT_BAT: [TAG_ANIMAL],
	MO_GIANT_SNAKE: [TAG_ANIMAL],
	MO_GIANT_LEECH: [TAG_ANIMAL],
	MO_SKELETON: [TAG_EVIL, TAG_UNDEAD],
	MO_LESSER_SKELETON: [TAG_EVIL, TAG_UNDEAD],
	MO_ZOMBIE: [TAG_EVIL, TAG_UNDEAD],
	MO_GOBLIN: [TAG_GOBLIN],
	MO_SHAMAN_GOBLIN: [TAG_GOBLIN],
	MO_BO_TROLL: [TAG_BOSS],
	MO_SUM_WOLF: [TAG_ANIMAL, TAG_SUMMONED],
	MO_SUM_HAMMER: [TAG_ANIMATED, TAG_SUMMONED],
	MO_SUM_HAMMER+1: [TAG_ANIMATED, TAG_SUMMONED],
	MO_SUM_HAMMER+2: [TAG_ANIMATED, TAG_SUMMONED],
}

static func hasTag(entity, tag: int) -> bool:
	if entity == null:
		return false
	if !entity is Monster:
		return false 
	if !monsterTags.has(entity.type):
		return false
	if monsterTags[entity.type].has(tag):
		return true
	return false

func monstersReader():
	var statsCsv = Utils.csvToDict("MONSTER_STATS.csv")
	var monstersCsv = Utils.csvToDict("MONSTERS.csv")
	for idx in monstersCsv.keys():
		if monsters.has(idx):
			monsters[idx][MO_NAME] = monstersCsv[idx]["Name"]
			monsters[idx][MO_CR] = monstersCsv[idx]["CR"]
			monsters[idx][MO_HP] = statsCsv[monsters[idx][MO_CR]]["HP-" + monstersCsv[idx]["Hp"]]
			monsters[idx][MO_HIT] = statsCsv[monsters[idx][MO_CR]]["Hit-" + monstersCsv[idx]["Hit"]]
			monsters[idx][MO_DMG] = Utils.diceToVector(monstersCsv[idx]["Damages"])
			# TODO Damage type
			monsters[idx][MO_CA] = statsCsv[monsters[idx][MO_CR]]["AC-" + monstersCsv[idx]["AC"]]
			monsters[idx][MO_PROT] = statsCsv[monsters[idx][MO_CR]]["Prot-" + monstersCsv[idx]["Prot"]]
			monsters[idx][MO_CASTER_LVL] = statsCsv[monsters[idx][MO_CR]]["Save-" + monstersCsv[idx]["Save"]]
			monsters[idx][MO_PHY] = statsCsv[monsters[idx][MO_CR]]["PHY-" + monstersCsv[idx]["PHY"]]
			monsters[idx][MO_WIL] = statsCsv[monsters[idx][MO_CR]]["PHY-" + monstersCsv[idx]["WIL"]]

# Stats
const CHAR_NAME = -1
const CHAR_CA = 0
const CHAR_PROT = 1
const CHAR_DMG = 2
const CHAR_HIT = 3
const CHAR_HPMAX = 4
const CHAR_HP = 5
const CHAR_LOCK = 6
const CHAR_GOLD = 7
const CHAR_LVL = 8
const CHAR_XP = 9
const CHAR_XPMAX = 10
const CHAR_R_SLASH = 11
const CHAR_R_BLUNT = 12
const CHAR_R_FIRE = 13
const CHAR_R_POISON = 14
const CHAR_R_RADIANT = 15
const CHAR_R_MAGIC = 16
const CHAR_R_ICE = 17
const CHAR_R_LIGHTNING = 18
const CHAR_FATIGUE = 19
const CHAR_FATIGUEMAX = 20

# Items general
var itemByStack = {}

# Weapons
const W_CLUB = 0
const W_DAGGER = 1
const W_HATCHET = 2
const W_MACE = 3
const W_SHORTSWORD = 4
const W_AXE = 5
const W_LONGSWORD = 6
const W_MORNING = 7
const W_STAFF = 100
const W_GREATCLUB = 101
const W_FELLING_AXE = 102
const W_MAUL = 103
const W_BROADSWORD = 104
const W_HALBERD = 105
const W_GREATAXE = 106
const W_ZWEIHANDER = 107

const W_NAME = 0
const W_HIT = 1 #Not used
const W_DMG = 2
const W_TYPE = 3
const W_RAR = 4
const W_2H = 5
const W_SKILL = 6
const W_ICON = 7

const weapons = {
	W_CLUB: 		["Club",		null, Vector2(1,  4), "B", 0, false, 0,  0],
	W_DAGGER:		["Dagger",		null, Vector2(1,  4), "S", 1, false, 0,  1],
	W_HATCHET: 		["Hatchet",		null, Vector2(1,  6), "S", 1, false, 2,  2],
	W_MACE: 		["Mace",		null, Vector2(1,  8), "B", 2, false, 2,  3],
	W_SHORTSWORD: 	["Shortsword",	null, Vector2(2,  4), "S", 3, false, 2,  4],
	W_AXE: 			["Hand axe",	null, Vector2(1, 10), "S", 4, false, 4,  5],
	W_LONGSWORD: 	["Longsword",	null, Vector2(2, 10), "S", 5, false, 4,  6],
	W_MORNING: 		["Morning star",null, Vector2(3,  6), "P", 6, false, 4,  7],
	
	W_STAFF: 		["Staff",		null, Vector2(1,  6), "B", 0, true, 0,  8],
	W_GREATCLUB: 	["Greatclub",	null, Vector2(1,  8), "B", 1, true, 0,  9],
	W_FELLING_AXE:	["Felling axe",	null, Vector2(1, 12), "S", 2, true, 2, 10],
	W_MAUL: 		["Maul",		null, Vector2(2,  6), "B", 3, true, 2, 11],
	W_BROADSWORD: 	["Broadsword",	null, Vector2(3,  4), "S", 4, true, 2, 12],
	W_HALBERD:		["Halberd",		null, Vector2(3, 10), "S", 5, true, 4, 13],
	W_GREATAXE:		["Greataxe",	null, Vector2(3, 12), "S", 6, true, 4, 14],
	W_ZWEIHANDER:	["Zweihander",	null, Vector2(4,  8), "S", 7, true, 4, 15],
}

const weaponDescriptions = {
	-1: "A rusty weapon.",
	W_CLUB: "A stick made of wood with a large knob on the end.",
	W_DAGGER: "A short double-edged knife with a sharp point.",
	W_HATCHET: "A small and light axe, it's a tool more than a weapon.",
	W_MACE: "A metal club with a heavy head on the end.",
	W_SHORTSWORD: "A slashing weapon with a short sharp blade.",
	W_AXE: "A strong crescent-shaped battle axe.",
	W_LONGSWORD: "",
	W_MORNING: "",
	
	W_STAFF: "A shaft made of hardwood, sometimes infused with magic.",
	W_GREATCLUB: "A club but large enough to be used two-handed.",
	W_FELLING_AXE: "An axe with a strong blade designed to chop wood.",
	W_MAUL: "A long-handled hammer with a heavy head.",
	W_BROADSWORD: "A heavy blade designed to be used two-handed.",
	W_HALBERD: "",
	W_GREATAXE: "",
	W_ZWEIHANDER: "",
}

var weaponsByRarity = {}

func weaponsReader():
	for idx in weapons.keys():
		var rarity = weapons[idx][W_RAR]
		if !weaponsByRarity.has(rarity):
			weaponsByRarity[rarity] = []
		weaponsByRarity[rarity].append(idx)

const SH_NAME = 0
const SH_AC = 1
const SH_PROT = 2
const SH_SKILL = 3
const SH_RAR = 4
const SH_ICON = 5

const SH_BUCKLER = 0
const SH_TARGE = 1
const SH_SHIELD = 2

const shields = {
	SH_BUCKLER: 	["Buckler",       1, 0, 1, 2, 33],
	SH_TARGE: 		["Targe",  		  1, 0, 3, 4, 34],
	SH_SHIELD: 		["Heater shield", 1, 0, 4, 4, 35]
}

const shieldDescriptions = {
	-1: "A rusty shield.",
	SH_BUCKLER: "Small round shield made of wood and leather.",
	SH_TARGE: "A round wooden shield covered by a thin layer of bronze.",
	SH_SHIELD: "",
}

var shieldsByRarity = {}

func shieldsReader():
	for idx in shields.keys():
		var rarity = shields[idx][SH_RAR]
		if !shieldsByRarity.has(rarity):
			shieldsByRarity[rarity] = []
		shieldsByRarity[rarity].append(idx)

# Armors
const A_NAME = 0
const A_CA = 1
const A_PROT = 2
const A_RAR = 3
const A_ICON = 4
const A_SKILL = 5
const A_HELM = 6

const A_ROBE = 0
const A_PADDED = 1
const A_LEATHER = 2
const A_BRIGANDINE = 3
const A_SCALEMAIL = 4
const A_PLATE = 5
const A_CAP = 10
const A_HELMET = 11

const armors = {
	A_ROBE: 		["Robe",			2, 0, 0, 18, 0, false],
	A_PADDED: 		["Padded armour",	3, 0, 0, 19, 1, false],
	A_LEATHER: 		["Leather armour",	4, 1, 1, 20, 2, false],
	A_BRIGANDINE: 	["Brigandine",		4, 1, 3, 21, 3, false],
	A_SCALEMAIL: 	["Scalemail",		5, 2, 4, 22, 4, false],
	A_PLATE: 		["Full plate",		5, 3, 6, 23, 5, false],
	
	A_CAP: 			["Leather cap",		0, 1, 2, 16, 2, true],
	A_HELMET: 		["Horned helm",		1, 1, 5, 17, 4, true],
}

const armorDescriptions = {
	-1: "A rusty armor.",
	A_ROBE: "A simple clothing made of fabric.",
	A_PADDED: "A jacket made of whool, stuffed to offer minor protection.",
	A_LEATHER: "A light armor covered with thin layers of animal hide.",
	A_BRIGANDINE: "A sturdy armor made of cloth with riveted steel plates.",
	A_SCALEMAIL: "",
	A_PLATE: "",
	
	A_CAP: "A simple helmet made of hardened leather and fur.",
	A_HELMET: "",
}

var armorsByRarity = {}

func armorsReader():
	for idx in armors.keys():
		var rarity = armors[idx][A_RAR]
		if !armorsByRarity.has(rarity):
			armorsByRarity[rarity] = []
		armorsByRarity[rarity].append(idx)

# Potions
const PO_HEALING = 0
const PO_ANTIDOTE = 1
const PO_STONESKIN_1 = 2
const PO_INVISIBILITY = 3
const PO_WOUNDS = 4
const PO_MIGHT = 5
const PO_BRILLANCE_1 = 6

const PO_NAME = 0
const PO_CAN_POP = 1
const PO_RAR = 2
const PO_ICON = 3 #24 -> 32
const PO_TURNS = 4
const PO_STACK = 5

const potions = {
	PO_HEALING: 	["Potion of healing", 		true, 0, 24, null, 0],
	PO_ANTIDOTE: 	["Antidote", 				true, 0, 25, null, 1],
	PO_STONESKIN_1: ["Potion of stoneskin I", 	true, 1, 26, 15, 2],
	PO_INVISIBILITY:["Potion of invisibility",	true, 1, 27, 25, 3],
	PO_WOUNDS: 		["Potion of cure wounds", 	true, 2, 28, null, 4],
	PO_MIGHT: 		["Potion of rage", 			true, 2, 29, 10, 5],
	PO_BRILLANCE_1: ["Potion of brillance I", 	true, 2, 30, 3, 6],
}

const potionDescriptions = {
	PO_HEALING: "Restores 50% of your total HP (rounds down).",
	PO_ANTIDOTE : "Cures any [Poison] status and grants [Protect from poison] for 10 turns.",
	PO_STONESKIN_1 : "Grants [Stoneskin III] (+3 to protection) for 15 turns.",
	PO_INVISIBILITY : "Grants [Lesser invisible] for 25 turns or until you attack, throw or cast a spell.",
	PO_WOUNDS : "Replenishes all you HP and cure a random injury.",
	PO_MIGHT : "Grants [Enraged] (double weapon damages but cannot cast spells and -2 to WIL saves) for 10 turns.",
	PO_BRILLANCE_1 : "Grants [Brillance I] (level 1 spells costs no uses) for 3 turns.",
}
 
var potionsByRarity = {}

func potionsReader():
	for idx in potions.keys():
		if !potions[idx][PO_CAN_POP]:
			continue
		var rarity = potions[idx][PO_RAR]
		if !potionsByRarity.has(rarity):
			potionsByRarity[rarity] = []
		potionsByRarity[rarity].append(idx)
		itemByStack[potions[idx][PO_STACK]] = idx

# Scrolls
const SC_NAME = 0
const SC_SP = 1
const SC_RANK = 2
const SC_RAR = 3
const SC_STACK = 4
const SC_ICON_ALL = 57

const SC_MAGIC_MISSILE = 0
const SC_BLINK = 1
const SC_REPEL_EVIL = 2
const SC_REVEAL = 3
const SC_ANIMALS = 4
const SC_LESSER_ACQ = 5
const SC_MIRROR_IMAGE = 6

const scrolls = {
	SC_MAGIC_MISSILE: 	["Scroll of magic missile", SP_MAGIC_MISSILE, 1, 0, 100],
	SC_BLINK: 			["Scroll of blink", SP_BLINK, 1, 0, 101],
	SC_REPEL_EVIL: 		["Scroll of repel evil", SP_REPEL_EVIL, 1, 1, 102],
	SC_REVEAL: 			["Scroll of reveal hidden", SP_REVEAL_HIDDEN, 1, 1, 103],
	SC_ANIMALS: 		["Scroll of conjure animals", SP_CONJURE_ANIMAL, 1, 2, 104],
	SC_LESSER_ACQ: 		["Scroll of lesser acquirement", SP_LESSER_AQUIREMENT, 0, 3, 105],
	SC_MIRROR_IMAGE: 	["Scroll of mirror images", SP_MIRROR_IMAGES, 1, 3, 106],
}

const scrollDescriptions = {
	SC_MAGIC_MISSILE: "Fires 3 arcane projectiles to random targets, each dealing %%DMG_1.",
	SC_BLINK: "Teleports yourself to a near random place.",
	SC_REPEL_EVIL: "Deals %%DMG_2 to all evil creatures (%%EVIL_TIP) at range 3.",
	SC_REVEAL: "All hidden doors appears on your map. Lasts %%TURNS_2.",
	SC_ANIMALS: "Conjures 1d2+1 wolves to fight by your side. Lasts until rest.",
	SC_LESSER_ACQ: "Creates a weapon, an armor, a scroll, a potion or golds from nothing.",
	SC_MIRROR_IMAGE: "Creates 3 illusions of yourself around you to fool your enemies. Every attack or spell has 50 % chances to hit an illusion instead of you. Lasts until rest."
}
 
var scrollsByRarity = {}

func scrollsReader():
	for idx in scrolls.keys():
		var rarity = scrolls[idx][SC_RAR]
		if !scrollsByRarity.has(rarity):
			scrollsByRarity[rarity] = []
		scrollsByRarity[rarity].append(idx)
		itemByStack[scrolls[idx][SC_STACK]] = idx

# Talimans
const TA_NAMES = 0
const TA_ICONS = 1
const TA_PROB = 2
const talismans = {
	0: [["Belt"], [42, 43], 0.125],
	1: [["Cloak", "Cape", "Mantle"], [44, 45], 0.25],
	2: [["Amulet", "Necklace", "Medallion"], [46, 47, 52, 53], 0.50],
	3: [["Ring"], [48, 49, 50, 51], 0.80],
	4: [["Boots", "Greaves"], [54, 55], 0.925],
	5: [["Bracers"], [56], 1.0]
}

# Throwings
const TH_KNIFE = 0
const TH_AXE = 1
const TH_JAVELIN = 2
const TH_FIRE = 3
const TH_HOLY = 4

const TH_NAME = 0
const TH_ICON = 1
const TH_DMG = 2
const TH_SKILL = 3
const TH_RAR = 4
const TH_EFFECT = 5
const TH_PROJ = 6
const TH_STACK = 7
const TH_CAN_POP = 8
const TH_UPGRADES = 9
const throwings = {
	TH_KNIFE: 		["Throwing knife", 	36, Vector2(1,  6), 0, 0, [],             PROJ_WHITE_S,    200, true, [TH_AXE, TH_JAVELIN]],
	TH_AXE: 		["Throwing axe", 	37, Vector2(1, 10), 2, 2, [],             PROJ_WHITE_M,    201, false, []],
	TH_JAVELIN: 	["Javelin", 		38, Vector2(2,  8), 4, 6, [],             PROJ_WHITE_LONG, 202, false, []],
	TH_FIRE: 		["Roped firebomb", 	39, null,           0, 2, SP_TH_FIREBOMB, PROJ_WHITE_R,    203, true, []],
	TH_HOLY: 		["Vial of holy water",40, null,         0, 2, SP_TH_HOLY,     PROJ_WHITE_R,    204, true, []],
	5: ["Sleep flask", 		41, null,           0, 6, SP_TH_SLEEP,    PROJ_WHITE_R,    205, true, []],
}

const throwingDescriptions = {
	-1: "",
	TH_KNIFE: "A light knife, designed to be thrown effectively.",
	TH_AXE: "A light axe, designed to be thrown effectively.",
	TH_FIRE: "A flask of explosive substance attached to a rope.",
	TH_HOLY: "A vial of water, blessed by a powerful divinity.",
}

const throwingEffects = {
	TH_FIRE: "Deals %%DMG_1 %%TH_TARGET_AREA.",
	TH_HOLY: "Deals %%DMG_1 %%TH_TARGET_AREA. Target only evil creatures (%%_EVIL_TIP).",
}
 
var throwingsByRarity = {}

func throwingsReader():
	for idx in throwings.keys():
		itemByStack[throwings[idx][TH_STACK]] = idx
		if !throwings[idx][TH_CAN_POP]:
			continue
		var rarity = throwings[idx][TH_RAR]
		if !throwingsByRarity.has(rarity):
			throwingsByRarity[rarity] = []
		throwingsByRarity[rarity].append(idx)

# Starting kits
const KIT_WP = 0
const KIT_SH = 1
const KIT_AR = 2
const KIT_PO = 3
const KIT_SC = 4
const KIT_TH = 5
const KIT_GO = 6
const KIT_LO = 7

const KIT_UNDEF = [-1, -1, -1, [], [], [], 0, 0]
const KIT_FIGHTER = [W_HATCHET, SH_BUCKLER, A_PADDED, [PO_HEALING, PO_HEALING], [], [TH_KNIFE, TH_KNIFE, TH_KNIFE], 30, 2]
#const KIT_FIGHTER = [W_HATCHET, SH_BUCKLER, A_PADDED, [PO_HEALING, PO_HEALING], [SC_MAGIC_MISSILE], [TH_KNIFE, TH_HOLY, TH_FIRE], 30, 2]
const KIT_THIEF =	[W_DAGGER, -1, A_PADDED, [PO_HEALING, PO_HEALING], [SC_BLINK], [TH_KNIFE, TH_KNIFE, TH_KNIFE], 45, 3]
const KIT_BARD =	[W_DAGGER, -1, A_ROBE, [PO_HEALING, PO_HEALING], [SC_BLINK], [TH_KNIFE, TH_KNIFE, TH_KNIFE], 45, 3]
const KIT_MAGE = 	[W_STAFF, -1, A_ROBE, [PO_HEALING, PO_HEALING], [SC_ANIMALS], [], 30, 2]
const KIT_CLERIC = 	[W_CLUB, SH_BUCKLER, A_ROBE, [PO_HEALING, PO_HEALING], [], [TH_HOLY], 30, 2]
const KIT_PALADIN = [W_GREATCLUB, -1, A_PADDED, [PO_HEALING, PO_HEALING], [], [], 30, 2]

const CLASS_KITS = {
	-1: KIT_UNDEF,
	CL_FIGHTER: KIT_FIGHTER,
	CL_THIEF: KIT_THIEF,
	CL_BARD: KIT_BARD,
	CL_MAGE: KIT_MAGE,
	CL_DRUID: KIT_MAGE,
	CL_CLERIC: KIT_CLERIC,
	CL_RANGER: KIT_PALADIN,
	CL_PALADIN: KIT_PALADIN,
}

# Enchantments
const ENCH_PLUS_1 = 0
const ENCH_PLUS_2 = 1
const ENCH_PLUS_3 = 2
const ENCH_FIRE_RESIST_1 = 3
const ENCH_POIS_RESIST_1 = 4
#const ENCH_ARCANE_SHIELD = 5
const ENCH_MIND = 6
const ENCH_RESISTANCE = 7
const ENCH_REJUVENATION = 8
const ENCH_VISION = 9
const ENCH_BLESSED = 10
const ENCH_LIFE_DRAIN = 11
const ENCH_IMP_MAGIC_MIS = 12
const ENCH_EMP_ENCH = 13
const ENCH_DESTRUCTION = 14
#const ENCH_PROTECTION = 15
const ENCH_ESCAPE = 16
#const ENCH_PARALYZE = 17
const ENCH_FLAMING_1 = 18
const ENCH_VENOM_1 = 19
const ENCH_PIERCING = 20
const ENCH_SHOCK_1 = 21
const ENCH_GOBLIN = 22
const ENCH_HOLY_1 = 23
#const ENCH_PRECISION = 24

const EN_NAME = 0
const EN_PREFIX = 1
const EN_SUFFIX = 2
const EN_MAJOR = 3
const EN_RARITY = 4
const EN_CAN_POP = 5
const EN_IS_PLUS = 6
const EN_SLOTS = 7

const EN_SLOT_WP = 0
const EN_SLOT_TH = 1
const EN_SLOT_AR = 2
const EN_SLOT_TA = 3
const EN_SLOT_ST = 4

const EN_TYPE_MINOR = 0
const EN_TYPE_MAJOR = 1

const enchants = {
	ENCH_PLUS_1: 		["", 					null, 			"+1", 					false, 1, false, true, [EN_SLOT_WP, EN_SLOT_AR]],
	ENCH_FIRE_RESIST_1: ["Fire resistance I", 	null, 			"of fire resistance", 	false, 1, true, false, [EN_SLOT_AR]],
	ENCH_POIS_RESIST_1: ["Poison resistance I",	null, 			"of poison resistance", false, 1, true, false, [EN_SLOT_AR]],
#	ENCH_ARCANE_SHIELD: ["Arcane shield", 		null, 			"of arcane shield", 	true,  2, true, false, [EN_SLOT_TA, EN_SLOT_AR]],
	ENCH_MIND: 			["Mind protection", 	null, 			"of willpower", 		false, 2, true, false, [EN_SLOT_AR]],
	ENCH_RESISTANCE: 	["Resistance", 			null, 			"of resistance", 		true,  3, true, false, [EN_SLOT_AR]],
	ENCH_REJUVENATION: 	["Rejuvenation", 		null, 			"of rejuvenation", 		true,  3, true, false, [EN_SLOT_TA, EN_SLOT_ST]],
	ENCH_VISION: 		["Improved vision", 	null, 			"of improved vision", 	false, 2, true, false, [EN_SLOT_AR]],
	ENCH_BLESSED: 		["Protect from Evil",	"Blessed", 		null, 					true,  2, true, false, [EN_SLOT_AR]],
	ENCH_LIFE_DRAIN: 	["Life drain", 			null, 			"of draining", 			false, 3, true, false, [EN_SLOT_TA]],
	ENCH_IMP_MAGIC_MIS:	["Improved magic missiles", null, 		"of the arcanist", 		false, 1, true, false, [EN_SLOT_TA, EN_SLOT_ST]],
	ENCH_EMP_ENCH: 		["Empowered enchantments",null, 		"of enchantment", 		false, 2, true, false, [EN_SLOT_TA, EN_SLOT_ST]],
#	ENCH_DESTRUCTION: 	["Destruction",			null, 			"of destruction", 		false, 3, true, false, [EN_SLOT_TA, EN_SLOT_ST]],
#	ENCH_PROTECTION: 	["Protection", 			null, 			"of protection", 		false, 3, true, false, [EN_SLOT_TA]],
	ENCH_ESCAPE: 		["Emergency escape",	null, 			"of escapism", 			false, 2, true, false, [EN_SLOT_TA]],
#	ENCH_PARALYZE: 		["Paralysis",			null, 			"of paralysis", 		false, 4, true, false, [EN_SLOT_TH]],
	ENCH_FLAMING_1: 	["Flaming I",			"Flaming",		"of fire", 				false, 1, true, false, [EN_SLOT_WP, EN_SLOT_TH]],
	ENCH_VENOM_1: 		["Venomous I",			"Venomous",		"of poison", 			false, 1, true, false, [EN_SLOT_WP, EN_SLOT_TH]],
	ENCH_PIERCING: 		["Piercing",			"Piercing",		"of piercing", 			false, 1, true, false, [EN_SLOT_WP]],
	ENCH_SHOCK_1: 		["Shocking I",			"Shocking",		"of shock", 			false, 2, true, false, [EN_SLOT_WP]],
	ENCH_GOBLIN: 		["Goblin slayer",		"Goblinslayer",	"of goblin slaying", 	false, 2, true, false, [EN_SLOT_WP]],
	ENCH_HOLY_1: 		["Holy wrath I",		"Blessed",		"of holy wrath", 		false, 3, true, false, [EN_SLOT_WP]],
#	ENCH_PRECISION: 	["Precision",			"Precise",		"of accuracy", 			false, 3, true, false, [EN_SLOT_WP]],
}

const enchantDescriptions = {
	ENCH_FIRE_RESIST_1: "* Fire resistance (%%_RESIST_TIP).",
	ENCH_POIS_RESIST_1: "* Poison resistance (%%_RESIST_TIP).",
#	ENCH_ARCANE_SHIELD: "Immunity to magic missile.",
	ENCH_MIND: "+1 to WIL save rolls.",
	ENCH_RESISTANCE: "+1 to PHY save rolls.",
	ENCH_REJUVENATION: "+3 HP when you cast an abjuration spell on yourself.",
	ENCH_VISION: "+1 to perception rolls.",
	ENCH_BLESSED: "+1 AC +1 to PHY save rolls against evil creatures (%%_EVIL_TIP) attacks and spells.",
	ENCH_LIFE_DRAIN: "Each kill grants you 1 HP.",
	ENCH_IMP_MAGIC_MIS: "Each projectile of magic missile deals 1 more damage.",
	ENCH_EMP_ENCH: "+1 to your enchantment spells DC.",
	ENCH_DESTRUCTION: "+1 damage dice to evocation spells but they cost two uses per cast.",
#	ENCH_PROTECTION: "+1 AC.",
	ENCH_ESCAPE: "Grants [Invisible] for 5 turns when droping low life.",
#	ENCH_PARALYZE: "Inflicts [Paralyzed] for 3 turns on a failed PHY saving throw DC 3.",
	ENCH_FLAMING_1: "Deals 1d4 fire damage.",
	ENCH_VENOM_1: "Apply [Poison II] on hit for 10 turns, no saving throw (%%_POISON_TIP).",
	ENCH_PIERCING: "Ignore 2 protection.",
	ENCH_SHOCK_1: "Deals 1d4 lightning damage.",
	ENCH_GOBLIN: "+1 to hit and +1 damages against goblins and hobgoblins.",
	ENCH_HOLY_1: "1d4 radiant damage against evil creatures (%%_EVIL_TIP).",
#	ENCH_PRECISION: "+1 to Hit rolls.",
}

# Type -> Slot -> Rarity
var enchantsByRarity = {
	EN_TYPE_MINOR: {},
	EN_TYPE_MAJOR: {}
}

func enchantsReader():
	for idx in enchants.keys():
		if !enchants[idx][EN_CAN_POP]:
			continue
		var eType = EN_TYPE_MINOR
		if enchants[idx][EN_MAJOR]:
			eType = EN_TYPE_MAJOR
		for slot in enchants[idx][EN_SLOTS]:
			var type = eType
			if slot == EN_SLOT_ST or slot == EN_SLOT_TA:
				type = EN_TYPE_MINOR
			if !enchantsByRarity[type].has(slot):
				enchantsByRarity[type][slot] = {}
			for rarity in range(enchants[idx][EN_RARITY], 9):
				if !enchantsByRarity[type][slot].has(rarity):
					enchantsByRarity[type][slot][rarity] = []
				enchantsByRarity[type][slot][rarity].append(idx)

# Gold
const GOLD_NAME = "Gold coins"
const GOLD_ICON = 59

# Lockpick
const LOCKPICK_NAME = "Lockpick"
const LOCKPICK_ICON = 58

# Spell schools
const SC_ENCHANTMENT = 0
const SC_EVOCATION = 1
const SC_DIVINATION = 2
const SC_ABJURATION = 3
const SC_CONJURATION = 4

const SP_NAME = 0
const SP_LVL = 1
const SP_SCHOOL = 2
const SP_LISTS = 3
const SP_PROJ = 4
const SP_ICON = 5
const SP_USES = 6
const SP_TARGET = 7
const SP_TARGET_SELF = 0
const SP_TARGET_TARGET = 1
const SP_TARGET_DIRECT = 2
const SP_TARGET_ITEM_CHOICE = 3
const SP_TARGET_RANDOM = 4
const SP_TARGET_AREA = 5
const SP_AREA = 8
const SP_SAVE = 9
const SAVE_WIL = 0
const SAVE_PHY = 1
const SAVE_NO = 2

const spells = {
	# Evocation
	SP_MAGIC_MISSILE: 	["Magic missile", 1, SC_EVOCATION, [true, false, false], PROJ_PURPLE_S, 0, [20, 20, 20], SP_TARGET_RANDOM, 0, SAVE_NO],
	SP_ELECTRIC_GRASP: 	["Shocking grasp", 1, SC_EVOCATION, [true, false, true], null, 1, [10, 10, 10], SP_TARGET_DIRECT, 1, SAVE_PHY],
	SP_HEAL: 			["Heal", 1, SC_EVOCATION, [false, true, true], null, 2, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_SMITE: 			["Sunscorch", 1, SC_EVOCATION, [false, true, false], null, 3, [10, 10, 10], SP_TARGET_DIRECT, 1, SAVE_PHY],
	SP_FIREBOLT: 		["Fire bolt", 1, SC_EVOCATION, [true, false, false], PROJ_RED_L, 4, [15, 15, 15], SP_TARGET_TARGET, 0, SAVE_PHY],
	SP_BURN_HANDS: 		["Burning hands", 2, SC_EVOCATION, [true, false, true], null, 5, [10, 10, 10], SP_TARGET_DIRECT, 3, SAVE_PHY],
	SP_LIGHT_BOLT: 		["Lightning bolt", 2, SC_EVOCATION, [true, true, true], PROJ_CYAN_ZAP, 6, [8, 8, 8], SP_TARGET_TARGET, 0, SAVE_PHY],
	SP_REPEL_EVIL: 		["Repel evil", 2, SC_EVOCATION, [false, true, false], null, 7, [10, 10, 10], SP_TARGET_SELF, 4, SAVE_WIL],
	SP_CURE_WOUNDS: 	["Cure wounds", 2, SC_EVOCATION, [false, true, true], null, 8, [3, 3, 3], SP_TARGET_SELF, 0, SAVE_NO],
	SP_FROST_NOVA: 		["Frost nova", 2, SC_EVOCATION, [true, false, false], null, 9, [5, 5, 5], SP_TARGET_AREA, 3, SAVE_PHY],
#	SP_FIREBALL: 		["Fireball", 3, SC_EVOCATION, [true, false, false], PROJ_RED_R, 10, [10, 10, 10], SP_TARGET_TARGET, 4, SAVE_PHY],
	# Enchantment
	SP_SLEEP:	 		["Sleep", 1, SC_ENCHANTMENT, [true, false, true], null, 15, [8, 8, 8], SP_TARGET_TARGET, 0, SAVE_WIL],
	SP_UNLOCK:	 		["Unlock", 1, SC_ENCHANTMENT, [true, false, false], null, 16, [5, 10, 15], SP_TARGET_DIRECT, 1, SAVE_NO],
	SP_BLESS: 			["Bless", 1, SC_ENCHANTMENT, [false, true, true], null, 17, [15, 15, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_COMMAND:	 		["Command", 1, SC_ENCHANTMENT, [false, true, false], null, 18, [5, 5, 5], SP_TARGET_TARGET, 0, SAVE_WIL],
	SP_LIGHT:	 		["Light", 1, SC_ENCHANTMENT, [true, true, true], null, 19, [20, 20, 20], SP_TARGET_SELF, 0, SAVE_NO],
	SP_NEGATE_ENER:	 	["Dispel magic", 2, SC_ENCHANTMENT, [true, true, true], null, 20, [8, 8, 8], SP_TARGET_SELF, 3, SAVE_WIL],
	SP_MIRROR_IMAGES:	["Mirror images", 2, SC_ENCHANTMENT, [true, false, false], null, 21, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_HOLY_BLADE:	 	["Holy weappon", 2, SC_ENCHANTMENT, [false, true, false], null, 22, [12, 12, 12], SP_TARGET_SELF, 0, SAVE_NO],
	SP_CURSE:	 		["Curse", 2, SC_ENCHANTMENT, [false, true, false], null, 23, [10, 10, 10], SP_TARGET_TARGET, 3, SAVE_WIL],
	SP_FIRE_BLADE:	 	["Fire weapon", 2, SC_ENCHANTMENT, [true, false, true], null, 24, [12, 12, 12], SP_TARGET_SELF, 0, SAVE_NO],
	# Divination
	SP_BLIND: 			["Blindness", 1, SC_DIVINATION, [true, false, true], null, 30, [15, 15, 15], SP_TARGET_TARGET, 0, SAVE_PHY],
	SP_MIND_SPIKE: 		["Mind spike", 1, SC_DIVINATION, [false, true, false], null, 31, [10, 10, 10], SP_TARGET_TARGET, 0, SAVE_WIL],
	SP_DETECT_EVIL:		["Detect evil", 1, SC_DIVINATION, [false, true, true], null, 32, [10, 10, 10], SP_TARGET_SELF, 0, SAVE_NO],
	SP_REVEAL_TRAPS:	["Find traps", 1, SC_DIVINATION, [true, true, true], null, 33, [5, 10, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_LOCATE_OBJECTS:	["Locate objects", 1, SC_DIVINATION, [true, false, false], null, 34, [2, 4, 6], SP_TARGET_SELF, 0, SAVE_NO],
	SP_REVEAL_WEAK:		["Reveal weakness", 2, SC_DIVINATION, [true, false, false], null, 35, [10, 10, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_REVEAL_HIDDEN:	["Reveal hidden", 2, SC_DIVINATION, [false, true, true], null, 36, [5, 5, 8], SP_TARGET_SELF, 0, SAVE_NO],
	SP_BLINK:			["Blink", 2, SC_DIVINATION, [true, false, false], null, 37, [10, 10, 20], SP_TARGET_SELF, 0, SAVE_NO],
	SP_TRUE_STRIKE:		["True strike", 2, SC_DIVINATION, [true, true, true], null, 38, [10, 10, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_FUMBLE:			["Break destiny", 2, SC_DIVINATION, [false, true, false], null, 39, [6, 6, 6], SP_TARGET_TARGET, 0, SAVE_WIL],
	# Abjuration
	SP_SHIELD:			["Shield", 1, SC_ABJURATION, [true, false, false], null, 45, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_MAGE_ARMOR:		["Armor", 1, SC_ABJURATION, [true, false, false], null, 46, [15, 15, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_ARMOR_OF_FAITH:	["Armor of faith", 1, SC_ABJURATION, [false, true, false], null, 47, [10, 10, 10], SP_TARGET_SELF, 0, SAVE_NO],
	SP_PROTECTION_FROM_EVIL:["Protection from evil", 1, SC_ABJURATION, [false, true, true], null, 49, [10, 10, 10], SP_TARGET_SELF, 0, SAVE_NO],
	SP_SANCTUARY:		["Sanctuary", 1, SC_ABJURATION, [false, true, true], null, 48, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_REPEL_MISS:		["Repel missiles", 2, SC_ABJURATION, [true, false, false], null, 50, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_FLAMESKIN:		["Fire aura", 2, SC_ABJURATION, [true, true, false], null, 51, [10, 10, 10], SP_TARGET_SELF, 0, SAVE_NO],
	SP_FREED_MOVE:		["Free action", 2, SC_ABJURATION, [true, true, true], null, 52, [8, 8, 8], SP_TARGET_SELF, 0, SAVE_NO],
	SP_PROTECT_POISON:	["Protection from poison", 2, SC_ABJURATION, [false, true, true], null, 53, [15, 15, 15], SP_TARGET_SELF, 0, SAVE_NO],
	SP_PROTECT_FIRE:	["Protection from fire", 2, SC_ABJURATION, [false, true, false], null, 54, [10, 10, 10], SP_TARGET_SELF, 0, SAVE_NO],
	# Conjuration
	SP_ACID_SPLASH: 	["Acid arrow", 1, SC_CONJURATION, [true, false, true], PROJ_GREEN_M, 60, [15, 15, 15], SP_TARGET_TARGET, 0, SAVE_PHY],
	SP_CONJURE_ANIMAL:	["Conjure animals", 1, SC_CONJURATION, [true, false, true], null, 61, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_SPIRITUAL_HAMMER:["Spiritual hammer", 1, SC_CONJURATION, [false, true, false], null, 62, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	SP_LESSER_AQUIREMENT:["Lesser acquirement", 1, SC_CONJURATION, [true, true, false], null, 63, [5, 5, 5], SP_TARGET_ITEM_CHOICE, 0, SAVE_NO],
	SP_STONE_MUD:		["Stone to mud", 2, SC_CONJURATION, [true, false, true], null, 65, [10, 10, 20], SP_TARGET_DIRECT, 0, SAVE_PHY],
	SP_POISON_CLOUD:	["Poison cloud", 2, SC_CONJURATION, [true, false, true], null, 66, [8, 8, 8], SP_TARGET_TARGET, 2, SAVE_PHY],
	SP_GUADRIAN_SPIRITS:["Spirit guardians", 2, SC_CONJURATION, [false, true, false], null, 67, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_PHY],
	SP_ANIMATE_SKELETONS:["Animate dead", 2, SC_CONJURATION, [true, true, false], null, 68, [5, 5, 5], SP_TARGET_SELF, 0, SAVE_NO],
	
	# Monster abilities
	SP_ZOMBIE_SCREAM:	[ null, null, null, [], null, null, 15, SP_TARGET_SELF, 3, SAVE_WIL],
	SP_SPIDER_BITE:		[ null, null, null, [], null, null, 6, SP_TARGET_TARGET, 1, SAVE_PHY],
	SP_SNAKE_CONSTRICT:	[ null, null, null, [], null, null, 15, SP_TARGET_TARGET, 1, SAVE_PHY],
	SP_LEECH_BITE:		[ null, null, null, [], null, null, 5, SP_TARGET_TARGET, 1, SAVE_PHY],
	
	# Boss abilities
	SP_TROLL_NET:		[ null, null, null, [], PROJ_WHITE_NET, null, 15, SP_TARGET_TARGET, 8, SAVE_PHY],
	SP_TROLL_STUN:		[ null, null, null, [], null, null, 15, SP_TARGET_TARGET, 1, SAVE_PHY],
	SP_TROLL_RAGE:		[ null, null, null, [], null, null, 15, SP_TARGET_SELF, 1, SAVE_NO],
	SP_TROLL_SUMMON:	[ null, null, null, [], null, null, 20, SP_TARGET_SELF, 1, SAVE_NO],
}

const spellDamages = {
	SP_MAGIC_MISSILE: 	[[1, 4, 0, DMG_MAGIC], [1, 4, 0, DMG_MAGIC], [1, 4, 0, DMG_MAGIC]],
	SP_ELECTRIC_GRASP: 	[[1, 12, 0, DMG_LIGHTNING], [1, 12, 0, DMG_LIGHTNING], [2, 12, 0, DMG_LIGHTNING]],
	SP_HEAL:	 		[[2, 4, 0, DMG_MAGIC], [2, 8, 0, DMG_MAGIC], [2, 10, 0, DMG_MAGIC]],
	SP_SMITE: 			[[2, 4, 0, DMG_RADIANT], [3, 4, 0, DMG_RADIANT], [4, 4, 0, DMG_RADIANT]],
	SP_FIREBOLT: 		[[1, 6, 2, DMG_FIRE], [1, 6, 4, DMG_FIRE], [1, 6, 6, DMG_FIRE]],
	SP_BURN_HANDS: 		[[2, 6, 0, DMG_FIRE], [2, 6, 0, DMG_FIRE], [3, 6, 0, DMG_FIRE]],
	SP_LIGHT_BOLT: 		[[2, 8, 0, DMG_LIGHTNING], [2, 8, 0, DMG_LIGHTNING], [2, 8, 0, DMG_LIGHTNING]],
	SP_REPEL_EVIL: 		[[2, 6, 0, DMG_RADIANT], [2, 6, 0, DMG_RADIANT], [2, 6, 0, DMG_RADIANT]],
	SP_FROST_NOVA: 		[[2, 4, 0, DMG_ICE], [2, 4, 0, DMG_ICE], [2, 4, 0, DMG_ICE]],
	SP_FIREBALL: 		[[3, 6, 0, DMG_FIRE], [3, 6, 0, DMG_FIRE], [3, 6, 0, DMG_FIRE]],
	SP_NEGATE_ENER: 	[[2, 8, 0, DMG_MAGIC], [2, 8, 0, DMG_MAGIC], [2, 8, 0, DMG_MAGIC]],
	SP_HOLY_BLADE: 		[[1, 4, 0, DMG_RADIANT], [1, 4, 0, DMG_RADIANT], [1, 6, 0, DMG_RADIANT]],
	SP_FIRE_BLADE: 		[[1, 4, 0, DMG_FIRE], [1, 4, 0, DMG_FIRE], [1, 6, 0, DMG_FIRE]],
	SP_MIND_SPIKE: 		[[1, 8, 0, DMG_MAGIC], [1, 8, 2, DMG_MAGIC], [1, 8, 4, DMG_MAGIC]],
	SP_FLAMESKIN: 		[[1, 4, 0, DMG_FIRE], [1, 4, 0, DMG_FIRE], [1, 4, 0, DMG_FIRE]],
	SP_ACID_SPLASH: 	[[2, 4, 0, DMG_SLASH], [3, 4, 0, DMG_SLASH], [4, 4, 0, DMG_SLASH]],
	SP_POISON_CLOUD: 	[[1, 6, 0, DMG_POISON], [1, 6, 0, DMG_POISON], [1, 8, 0, DMG_POISON]],
	SP_GUADRIAN_SPIRITS:[[1, 4, 0, DMG_RADIANT], [1, 4, 0, DMG_RADIANT], [1, 4, 0, DMG_RADIANT]],
	
	SP_TH_FIREBOMB: [[3, 6, 0, DMG_FIRE], [3, 6, 0, DMG_FIRE], [3, 6, 0, DMG_FIRE]],
	SP_TH_HOLY: [[2, 4, 0, DMG_RADIANT], [2, 4, 0, DMG_RADIANT], [2, 4, 0, DMG_RADIANT]],
}

const spellTurns = {
	SP_REPEL_EVIL: [3, 3, 3],
	SP_FROST_NOVA: [5, 5, 5],
	SP_SLEEP: [15, 15, 15],
	SP_BLESS: [15, 30, 30],
	SP_COMMAND: [5, 5, 5],
	SP_LIGHT: [50, 50, 50],
	SP_HOLY_BLADE: [25, 25, 25],
	SP_CURSE: [15, 15, 15],
	SP_FIRE_BLADE: [25, 25, 25],
	SP_BLIND: [15, 15, 15],
	SP_DETECT_EVIL: [40, 40, 40],
	SP_REVEAL_TRAPS: [40, 40, 40],
	SP_REVEAL_WEAK: [10, 10, 10],
	SP_TRUE_STRIKE: [25, 25, 25],
	SP_FUMBLE: [4, 6, 6],
	SP_SHIELD: [25, 25, 25],
	SP_ARMOR_OF_FAITH: [100, 100, 100],
	SP_PROTECTION_FROM_EVIL: [15, 25, 25],
	SP_SANCTUARY: [15, 15, 15],
	SP_FLAMESKIN: [20, 20, 20],
	SP_FREED_MOVE: [25, 25, 25],
	SP_PROTECT_POISON: [25, 25, 25],
	SP_PROTECT_FIRE: [25, 25, 25],
	SP_SPIRITUAL_HAMMER: [40, 40, 40],
	SP_POISON_CLOUD: [10, 10, 10],
	SP_GUADRIAN_SPIRITS: [5, 5, 10],
}

var spellDescriptions = {
	SP_MAGIC_MISSILE: [
		"Fires arcane projectiles to random targets, each dealing %%DMG_1. No saving throw.",
		"Fires 2 projectiles.",
		"Fires 3 projectiles.",
		"Fires 4 projectiles."
	],
	SP_ELECTRIC_GRASP: [
		"Deals electrical damages to %%CONTACT.",
		"%%D_DMG_1.",
		"Also inflicts [PARALYZED] the target for two turns.",
		"%%INC_DMG_3."
	],
	SP_HEAL: [
		"Conjures healing energies to cure your wounds.",
		"Heals you for %%DMGN_1 damages.",
		"Increases healing to %%DMGN_2.",
		"Increases healing to %%DMGN_3."
	],
	SP_SMITE: [
		"Conjures a beam of sunlight to inflict radiant damages to %%LINE.",
		"%%D_DMG_1.",
		"%%INC_DMG_2.",
		"%%INC_DMG_3."
	],
	SP_FIREBOLT: [
		"Fires a bolt of flame to %%TARGET.",
		"%%D_DMG_1.",
		"%%INC_DMG_2.",
		"%%INC_DMG_3."
	],
	SP_BURN_HANDS: [
		"Deals fire damages to all creatures in a 3-range cone in front of you.",
		"",
		"%%D_DMG_2.",
		"%%INC_DMG_3."
	],
	SP_LIGHT_BOLT: [
		"Deals electrical damages to a creature at range and bounce to another creature.",
		"",
		"%%D_DMG_2.",
		"Bounce a second time."
	],
	SP_REPEL_EVIL: [
		"Deals radiant damages to all evil creatures (%%EVIL_TIP) at range 3.",
		"",
		"%%D_DMG_2.",
		"Also inflicts [TERROR] for %%TURNS_3."
	],
	SP_CURE_WOUNDS: [
		"Accelerate your natural healing to cure your injuries.",
		"",
		"Heals a random injury.",
		"Also restore 100 fatigue."
	],
	SP_FROST_NOVA: [
		"Creates a ring of frost around you. Deals frost damages and inflicts [IMMOBILE] for %%TURNS_1.",
		"",
		"%%D_DMG_2 at range 2.",
		"Increases range to 3."
	],
	SP_SLEEP: [
		"Forces a creature to fall asleep. Any damage will break the spell.",
		"Inflicts [SLEEP] for %%TURNS_1 to a creature at range.",
		"Also targets all creatures at range 1.",
		"Also targets all creatures at range 3."
	],
	SP_UNLOCK: [
		"Magically opens a locked door or chest.",
		"%%USES_1.",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_BLESS: [
		"Bless you with divine energy to improve all your save rolls.",
		"+1 to all save rolls for %%TURNS_1.",
		"Lasts for %%TURNS_2.",
		"Lasts until rest.",
	],
	SP_COMMAND: [
		"Commands another creature with a single word to stay immobile.",
		"Inflicts [TERROR] for %%TURNS_1.",
		"Lasts %%TURNS_2.",
		"Lasts %%TURNS_3.",
	],
	SP_LIGHT: [
		"Surrounds you with a floating light that follows you for %%TURNS_1.",
		"Grants +1 range.",
		"Grants +1 perception rolls.",
		"Lasts until rest.",
	],
	SP_NEGATE_ENER: [
		"Dissipate one magical spell to targets and banish conjured creatures. Deals %%DMG_1 if a status is dispelled.",
		"",
		"Targets all creatures in range 3.",
		"Targets all creatures in range 5.",
	],
	SP_MIRROR_IMAGES: [
		"Creates illusions of yourself around you to fool your enemies. Every attack or spell has 50 % chances to hit an illusion instead of you. Lasts until rest.",
		"",
		"Creates 3 illusions.",
		"Creates 4 illusions.",
	],
	SP_HOLY_BLADE: [
		"Imbues your weapon with sacred powers to add radiant damages to your attacks. Lasts %%TURNS_1.",
		"",
		"+%%DMG_2 damages.",
		"+%%DMG_3 damages.",
	],
	SP_CURSE: [
		"Curse your enemies, they have -2 to all their save rolls. Target one creature at range and all surrounding creatures at range 3. Lasts %%TURNS_2.",
		"",
		"Targets have -1 to the save roll.",
		"Targets have -2 to the save roll.",
	],
	SP_FIRE_BLADE: [
		"Surrounds your weapon with a magic flame to add fire damages to your attacks. Lasts %%TURNS_1.",
		"",
		"+%%DMG_2 damages.",
		"+%%DMG_3 damages.",
	],
	SP_BLIND: [
		"Causes the target to become blind (reduce range to 3 and -1 to hit rolls) for %%TURNS_1.",
		"Targets %%TARGET.",
		"Also targets all creatures at range 1.",
		"Also targets all creatures at range 3.",
	],
	SP_MIND_SPIKE: [
		"Reaches another creature's mind to deals magic damages.",
		"%%D_DMG_1.",
		"%%INC_DMG_2.",
		"%%INC_DMG_3."
	],
	SP_DETECT_EVIL: [
		"Detects all evil creatures (%%EVIL_TIP) on the current floor. No saving throw.",
		"Lasts %%TURNS_1.",
		"Inflicts [VULNERABLE] (ignore Prot) to revealed creatures.",
		"%%USES_3."
	],
	SP_REVEAL_TRAPS: [
		"Reveals all traps on the current floor. Lasts %%TURNS_1.",
		"%%USES_1.",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_LOCATE_OBJECTS: [
		"Reveals all items and chests on the current floor. Lasts for the whole floor.",
		"%%USES_1.",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_SHIELD: [
		"Protects you with an invisible barrier that absorbs incoming damages. Lasts %%TURNS_1.",
		"Absorbs 10 damages.",
		"Absorbs 15 damages.",
		"Absorbs 20 damages."
	],
	SP_REVEAL_WEAK: [
		"Allows you to see the true nature of creatures. You ignore their resistances. Lasts %%TURNS_2.",
		"",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_REVEAL_HIDDEN: [
		"All hidden doors appears on your map.",
		"",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_BLINK: [
		"Teleports yourself to a near random place.",
		"",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_TRUE_STRIKE: [
		"Improves your aim, grants +1 to Hit rolls and you are immune to [BLIND] for %%TURNS_2.",
		"",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_FUMBLE: [
		"Provokes an extreme bad luck to a creature at range. It will roll only 1s with dice.",
		"",
		"Lasts %%TURNS_2.",
		"Lasts %%TURNS_3."
	],
	SP_MAGE_ARMOR: [
		"Creates a magical field of force that replaces your armor. Lasts until rest.",
		"Set your AC to 4.",
		"Set your AC to 5.",
		"Set your AC to 6."
	],
	SP_ARMOR_OF_FAITH: [
		"Invokes divine forces to protect you during %%TURNS_1.",
		"Grants +1 CA.",
		"Grants +2 Protection.",
		"Lasts until rest."
	],
	SP_PROTECTION_FROM_EVIL: [
		"Protects you from spells casted by evil creatures (%%EVIL_TIP). Lasts %%TURNS_1.",
		"Grants +1 to all save rolls.",
		"Lasts %%TURNS_2.",
		"Increases bonus to +2."
	],
	SP_SANCTUARY: [
		"Prevent any creatures to harm you until you attack, drink a potion or cast a spell.",
		"Lasts %%TURNS_1.",
		"You can drink potions.",
		"You can cast spells on yourself."
	],
	SP_REPEL_MISS: [
		"Creates a invisible field around you. It may deflect every missile targeting you (not spells). Lasts until rest.",
		"",
		"15% chances to deflect.",
		"25% chances to deflect."
	],
	SP_FLAMESKIN : [
		"Surrounds you with a 2-range aura of magic fire. It deals 1 fire damage every turn to creatures and %%DMG_2 to a melee attacker.",
		"",
		"Lasts %%TURNS_2",
		"Adds * to your fire resistance."
	],
	SP_FREED_MOVE : [
		"Frees and immunes you to effects that can restrain your actions. Lasts %%TURNS_2.",
		"",
		"Immune to [SLOW], [IMMOBILIZED] and [PARALYZED].",
		"Also immune to [TERROR]."
	],
	SP_PROTECT_POISON : [
		"Protects you against the poison damages. Lasts %%TURNS_2. Also cure [POISONNED] status on cast.",
		"",
		"Adds * to your poison resistance.",
		"You are immune to poison damages."
	],
	SP_PROTECT_FIRE : [
		"Protects you against the fire damages. Increases your fire resistance and maximum fire resistance. Lasts %%TURNS_2.",
		"",
		"Adds * to your fire resistance.",
		"Adds * to your maximum fire resistance."
	],
	SP_ACID_SPLASH: [
		"Creates a magic arrow that inflicts acid damages to a target at range. It bypasses protection and resistances.",
		"%%D_DMG_1.",
		"%%INC_DMG_2.",
		"%%INC_DMG_3."
	],
	SP_CONJURE_ANIMAL: [
		"Conjures wolves to fight by your side. Lasts until rest.",
		"Conjures 1d2 wolves.",
		"Conjures 1d2+1 wolves.",
		"Conjures 1d2+2 wolves.",
	],
	SP_SPIRITUAL_HAMMER: [
		"Conjures an animated hammer that will fight your enemies.",
		"Convokes a hammer for %%TURNS_1.",
		"Improves the hammer.",
		"Improves the hammer."
	],
	SP_LESSER_AQUIREMENT: [
		"Creates a small object from nothing.",
		"Creates a weapon, an armor, a scroll, a potion or golds.",
		"Improves object quality.",
		"Improves object quality."
	],
	SP_STONE_MUD: [
		"Transmutes all stone-made object on a line into a pile of mud.",
		"",
		"%%USES_2.",
		"%%USES_3."
	],
	SP_POISON_CLOUD: [
		"Creates a cloud of deadly gas that will float on a 2-range wide area around the target. Lasts %%TURNS_2.",
		"",
		"%%D_DMG_2 per turn.",
		"%%INC_DMG_3 per turn."
	],
	SP_GUADRIAN_SPIRITS: [
		"Creates a sacred aura of conjured spirits around you dealing %%DMG_1 every turn.",
		"",
		"Lasts %%TURNS_2.",
		"Lasts %%TURNS_3."
	],
	SP_ANIMATE_SKELETONS: [
		"Animates skeletons to fight for you. Lasts until rest.",
		"",
		"Animates 2 skeletons.",
		"Animates an additionnal archer skeleton."
	],
	
	SP_ZOMBIE_SCREAM: "screams at",
	SP_SPIDER_BITE: "bites",
	SP_SNAKE_CONSTRICT: "constricts",
	SP_LEECH_BITE: "vampirizes",
	
	SP_TROLL_NET: "throws a net at",
	SP_TROLL_STUN: "stikes a mighty blow unpon",
	SP_TROLL_RAGE: "enrages",
}

const spellsPerSchool: Dictionary = {}

func spellsReader():
	for idx in spells.keys():
		var school = spells[idx][SP_SCHOOL]
		var rank = spells[idx][SP_LVL]
		var list = spells[idx][SP_LISTS]
		if list.empty():
			continue
		for l in range(3):
			if not list[l]:
				continue
			if !spellsPerSchool.has(l):
				spellsPerSchool[l] = {}
			if !spellsPerSchool[l].has(school):
				spellsPerSchool[l][school] = {}
			if !spellsPerSchool[l][school].has(rank):
				spellsPerSchool[l][school][rank] = []
			spellsPerSchool[l][school][rank].append(idx)

# Statuses
const STATUS_SLEEP = 0
const STATUS_TERROR = 1
const STATUS_BLIND = 2
const STATUS_PARALYZED = 3
const STATUS_VULNERABLE = 4
const STATUS_POISON = 5
const STATUS_IMMOBILE = 6
const STATUS_CURSE = 7
const STATUS_FUMBLE = 8
const STATUS_NO_HEAL = 9

const STATUS_LIGHT = 100
const STATUS_DETECT_EVIL = 101
const STATUS_REVEAL_TRAPS = 102
const STATUS_BLESSED = 103
const STATUS_SHIELD = 104
const STATUS_MAGE_ARMOR = 105
const STATUS_PROTECTED = 106
const STATUS_PROTECT_EVIL = 107
const STATUS_SANCTUARY = 108
const STATUS_INVISIBLE = 109
const STATUS_ARMOR_OF_FAITH = 110
const STATUS_LOCATE_OBJECTS = 111
const STATUS_MIRROR_IMAGES = 112
const STATUS_HOLY_BLADE = 113
const STATUS_FIRE_BLADE = 114
const STATUS_REVEAL_WEAKNESS = 115
const STATUS_REVEAL_HIDDEN = 116
const STATUS_TRUE_STRIKE = 117
const STATUS_FIRE_AURA = 118
const STATUS_FREED_MOVE = 119
const STATUS_SPIRIT_GUARD = 120
const STATUS_PROTECT_FIRE = 121
const STATUS_PROTECT_POISON = 122
const STATUS_REPEL_MISSILES = 123
const STATUS_REGENERATE = 124

const STATUS_BRILLANCE = 180
const STATUS_ENRAGED = 181

const STATUS_WILLPOWER = 200
const STATUS_PHYSICS = 201
const STATUS_PRECISION = 202
const STATUS_PROTECTION = 203
const STATUS_VISION = 204
const STATUS_FIRE_WP = 206
const STATUS_POIS_WP = 207
const STATUS_HOLY_WP = 208
const STATUS_SHOCK_WP = 209
const STATUS_GOBLIN_WP = 210

const STATUS_TROLL_RAGE = 1000
const STATUS_TROLL_REGEN = 1001
const STATUS_TROLL_STOP_REGEN = 1002

const STATUS_RESIST = 10000

const STATUS_ENCHANT = 20000

#const STATUS_FEAT_FIGHTER = 20000 + FEAT_FIGHTER
#const STATUS_FEAT_THIEF = 20000 + FEAT_THIEF
#const STATUS_FEAT_PALADIN = 20000 + FEAT_PALADIN
#const STATUS_FEAT_BARD = 20000 + FEAT_BARD
#const STATUS_FEAT_DRUID = 20000 + FEAT_DRUID
#const STATUS_FEAT_RANGER = 20000 + FEAT_RANGER

const monsterStatuses = {
	MO_BO_TROLL: [STATUS_TROLL_REGEN]
}

const statusesDescriptions = {
	STATUS_SLEEP: [
		"You fell into a magical slumber. You cannot act but any damage will wake you up."
	],
	STATUS_TERROR: [
		"A deep fear and distress prevent you to move. You cannot act."
	],
	STATUS_BLIND: [
		"Your vision is dimished drastically. You have a -1 penalty to your HIT dice rolls and your range is reduced to 3."
	],
	STATUS_PARALYZED: [
		"Your muscles don't respond to your commands. You cannot act."
	],
	STATUS_VULNERABLE: [
		"Your defences are breached. Any attack will bypass your PROT."
	],
	STATUS_POISON: [
		"Your are sick and suffer 1 poison damage/rank each 5 turns."
	],
	STATUS_IMMOBILE: [
		"Your are kept on place, you cannot move."
	],
	STATUS_CURSE: [
		"A baleful curse hangs over you, you have a -2 malus to all you save rolls."
	],
	STATUS_FUMBLE: [
		"The threads of your destiny are torned. All odds are against you, you will roll a 1 with dice every time."
	],
	STATUS_NO_HEAL: [
		"You feel maladive, you cannot recover HP by any means."
	],
	
	STATUS_LIGHT: [
		"A floating glow follows you, enlighting your surroundings. It grants you +1 range.",
		"A floating glow follows you, enlighting your surroundings. It grants you +1 range and +1 to perception rolls.",
	],
	STATUS_DETECT_EVIL: [
		"You detect the negative aura of evil enemies (undeads and demons). They appear on you map.",
		"You detect the negative aura of evil enemies (undeads and demons). They appear on you map and they gain [Vulnerable] (you ignore their protection).",
	],
	STATUS_REVEAL_TRAPS: [
		"All traps appear on your map, and you reveal them when they are in sight."
	],
	STATUS_LOCATE_OBJECTS: [
		"All items and chests appear on wour map."
	],
	STATUS_BLESSED: [
		"A sacred blessing stands upon your, protecting yourself against spells. It grants you +1 to all save rolls."
	],
	STATUS_SHIELD: [
		"A magical shield protects you against attacks. It will absorb as much incoming damages as its rank."
	],
	STATUS_MAGE_ARMOR: [
		"A protective force surrounds you and replace your armor. Set your AC to 4 if it's lower.",
		"A protective force surrounds you and replace your armor. Set your AC to 5 if it's lower.",
		"A protective force surrounds you and replace your armor. Set your AC to 6 if it's lower.",
	],
	STATUS_ARMOR_OF_FAITH: [
		"A shimmering field surrounds you and protect you. It grants +1 AC.",
		"A shimmering field surrounds you and protect you. It grants +1 AC and +2 Prot."
	],
	STATUS_PROTECT_EVIL: [
		"You are protected aginst spells casted evil creatures (%%EVIL_TIP). You gains +1 to save rolls against such spells.",
		"You are protected aginst spells casted evil creatures (%%EVIL_TIP). You gains +2 to save rolls against such spells.",
	],
	STATUS_SANCTUARY: [
		"You are protected by a divine barrier preventing any attack against you. The shield disappears if you attack, drink a potion or cast a spell.",
		"You are protected by a divine barrier preventing any attack against you. The shield disappears if you attack or cast a spell.",
		"You are protected by a divine barrier preventing any attack against you. The shield disappears if you attack or cast an offensive spell.",
	],
	STATUS_INVISIBLE: [
		"Your form fades from view, you are invisible to others. This effect ends immediately if you attack or cast a spell.",
		"Your form fades from view, you are invisible to others."
	],
	STATUS_MIRROR_IMAGES: [
		"You surrounded by illusions (1 per status rank) of youself, fooling your enemies. Each attack or spell targeting you has 50% to destroy an illusion instead of you."
	],
	STATUS_HOLY_BLADE: [
		"Your weapon is imbued with sacred powers, it adds 1d4 radiant damages to your attacks.",
		"Your weapon is imbued with sacred powers, it adds 1d6 radiant damages to your attacks.",
	],
	STATUS_FIRE_BLADE: [
		"Your weapon is imbued with magic fire, it adds 1d4 fire damages to your attacks.",
		"Your weapon is imbued with magic fire, it adds 1d6 fire damages to your attacks.",
	],
	STATUS_REVEAL_WEAKNESS: [
		"You third eye is opened, allowing you to distinguish the true nature of enemies. You ignore their resistances."
	],
	STATUS_REVEAL_HIDDEN: [
		"You can feel nearby hidden secrets. All secret doors appear on your map."
	],
	STATUS_TRUE_STRIKE: [
		"Your vision is enhanced, you have +1 to your hit rolls and you are immune to [BLIND]."
	],
	STATUS_FIRE_AURA: [
		"You are surrounded by fire, creatures at range 1 suffers 1 fire damage per turn, attacker suffers 1d4 fire damages."
	],
	STATUS_FREED_MOVE: [
		"You are magically protected against [SLOW], [IMMOBILIZED] and [PARALYZED].",
		"You are magically protected against [SLOW], [IMMOBILIZED], [PARALYZED] and [TERROR].",
	],
	STATUS_SPIRIT_GUARD: [
		"You are protected by the spirits fo your ancestors, creatures at range 1 suffers 1d4 radiant damages per turn. "
	],
	STATUS_PROTECT_FIRE: [
		"You are protected against fire damages, grants * in Fire resistance.",
		"You are heavily protected against fire damages, grants ** in Fire resistance.",
	],
	STATUS_PROTECT_POISON: [
		"You are protected against poison damages, grants * in Poison resistance.",
		"You are immune to all poison damages.",
	],
	STATUS_REPEL_MISSILES: [
		"You are protected against any normal projectiles.",
		"You are protected against any normal or magical projectiles.",
	],
	STATUS_REGENERATE: [
		"Healing energies flows through your body. You regain 1PV/rank each turn."
	],
	
	STATUS_PROTECTED: [
		"Your skin is hardened, increasing your protection by 1 per rank of this status."
	],
	STATUS_BRILLANCE: [
		"Magic courses through your body. All level 1 spells are free to cast.",
		"Magic courses through your body. All level 1 and 2 spells are free to cast.",
		"Magic courses through your body. All spells are free to cast."
	],
	STATUS_ENRAGED: [
		"Doubles your weapon damage, but you cannot cast spells and you suffer a -2 penalty to WIL saves."
	],
}

const statusPrefabs = {
	STATUS_SLEEP: 			["Sleep", 			1, null, null, STATUS_SLEEP, null, null, false, true],
	STATUS_TERROR: 			["Terror", 			0, null, null, STATUS_TERROR, null, null, false, false, true],
	STATUS_BLIND: 			["Blind", 			15, null, null, STATUS_BLIND, null, null, false, false, true],
	STATUS_PARALYZED: 		["Paralyzed", 		16, null, null, STATUS_PARALYZED, null, null, false, false, true],
	STATUS_VULNERABLE:		["Vulenrable", 		17, null, null, STATUS_VULNERABLE, null, null, false, false, true],
	STATUS_POISON: 			["Poisoned", 		4, null, null, STATUS_POISON, null, null, false, false, true],
	STATUS_IMMOBILE: 		["Immobilized", 	20, null, null, STATUS_IMMOBILE, null, null, false, false, true],
	STATUS_CURSE: 			["Cursed", 			2, null, null, STATUS_CURSE, null, null, false, false, true],
	STATUS_FUMBLE: 			["Broken destiny", 	19, null, null, STATUS_FUMBLE, null, null, false, false, true],
	STATUS_NO_HEAL:			["Weakened", 		5, null, null, STATUS_NO_HEAL, null, null, false, false, true],
	
	STATUS_LIGHT: 			["Light", 			91, null, null, STATUS_LIGHT, null, null, false, true, true],
	STATUS_DETECT_EVIL: 	["Detect evil", 	54, null, null, STATUS_DETECT_EVIL, null, null, false, true, true],
	STATUS_REVEAL_TRAPS: 	["Find traps", 		50, null, null, STATUS_REVEAL_TRAPS, null, null, false, true, true],
	STATUS_LOCATE_OBJECTS: 	["Locate objects", 	51, null, null, STATUS_LOCATE_OBJECTS, null, null, false, true, true],
	STATUS_BLESSED: 		["Blessed", 		90, null, null, STATUS_BLESSED, null, null, false, true, true],
	STATUS_SHIELD: 			["Shield", 			38, null, null, STATUS_SHIELD, null, null, false, true, true],
	STATUS_MAGE_ARMOR: 		["Mage armor", 		31, null, null, STATUS_MAGE_ARMOR, null, null, false, true, true],
	STATUS_ARMOR_OF_FAITH: 	["Armor of faith", 	93, null, null, STATUS_ARMOR_OF_FAITH, null, null, false, true, true],
	STATUS_PROTECT_EVIL: 	["Protection from evil",32, null, null, STATUS_PROTECT_EVIL, null, null, false, true, true],
	STATUS_SANCTUARY: 		["Sanctuary", 		33, null, null, STATUS_SANCTUARY, null, null, false, true, true],
	STATUS_INVISIBLE: 		["Invisibility", 	55, null, null, STATUS_INVISIBLE, null, null, false, true, true],
	STATUS_PROTECTED: 		["Protected", 		74, null, null, STATUS_PROTECTED, null, null, false, true, true],
	STATUS_MIRROR_IMAGES: 	["Mirror images", 	30, null, null, STATUS_MIRROR_IMAGES, null, null, false, true, true],
	STATUS_HOLY_BLADE: 		["Holy weapon", 	92, null, null, STATUS_HOLY_BLADE, null, null, false, true, true],
	STATUS_FIRE_BLADE: 		["Fire weapon", 	70, null, null, STATUS_FIRE_BLADE, null, null, false, true, true],
	STATUS_REVEAL_WEAKNESS: ["Reveal weakness", 52, null, null, STATUS_REVEAL_WEAKNESS, null, null, false, true, true],
	STATUS_REVEAL_HIDDEN: 	["Reveal hidden", 	53, null, null, STATUS_REVEAL_HIDDEN, null, null, false, true, true],
	STATUS_TRUE_STRIKE: 	["True strike", 	71, null, null, STATUS_TRUE_STRIKE, null, null, false, true, true],
	STATUS_FIRE_AURA: 		["Fire aura", 		72, null, null, STATUS_FIRE_AURA, null, null, false, true, true],
	STATUS_FREED_MOVE:		["Freedom of movement", 35, null, null, STATUS_FREED_MOVE, null, null, false, true, true],
	STATUS_SPIRIT_GUARD: 	["Spirit guardians", 95, null, null, STATUS_SPIRIT_GUARD, null, null, false, true, true],
	STATUS_PROTECT_FIRE: 	["Protect from fire", 37, null, null, STATUS_RESIST + DMG_FIRE, null, null, false, true, true],
	STATUS_PROTECT_POISON: 	["Protect from poison", 36, null, null, STATUS_RESIST + DMG_POISON, null, null, false, true, true],
	STATUS_REPEL_MISSILES: 	["Deflect projectiles", 34, null, null, STATUS_REPEL_MISSILES, null, null, false, true, true],
	STATUS_REGENERATE: 		["Regenerate", 		94, null, null, STATUS_REGENERATE, null, null, false, true, true],
	
	STATUS_BRILLANCE: 		["Brillance", 		56, null, null, STATUS_BRILLANCE, null, null, false, true, true],
	STATUS_ENRAGED: 		["Enraged", 		73, null, null, STATUS_ENRAGED, null, null, false, true, true],
	
	STATUS_TROLL_RAGE: 		["Troll rage", 		73, null, null, STATUS_ENRAGED, null, null, false, true, true],
	STATUS_TROLL_REGEN:		["Troll regeneration", 75, null, 2, STATUS_TROLL_REGEN, null, null, false, true, false],
	STATUS_TROLL_STOP_REGEN:["Blocked regeneration", 5, 15, 0, STATUS_NO_HEAL, null, null, false, false, false],
}

const FE_NAME = 0
const FE_CHOOSE = 1
const FE_SUBS = 2

const feats = {
	FEAT_FIGHTER: ["Trained soldier", false, []],
	FEAT_THIEF: ["Nimble fingers", false, []],
	FEAT_MAGE: ["Specialization", false, [FEAT_ABJURER, FEAT_CONJURER, FEAT_DIVINER, FEAT_ENCHANTER]],
	FEAT_CLERIC: ["Sphere", false, [FEAT_SPHERE_WAR, FEAT_SPHERE_ASTRAL, FEAT_SPHERE_LAW]],
	FEAT_PALADIN: ["Holy warrior", false, []],
	FEAT_BARD: ["Ancient knowledge", false, []],
	FEAT_DRUID: ["Force of nature", false, []],
	FEAT_RANGER: ["Woodman", false, []],
	
	FEAT_ABJURER: ["Abjurer", false, []],
	FEAT_ENCHANTER: ["Enchanter", false, []],
	FEAT_CONJURER: ["Conjurer", false, []],
	FEAT_DIVINER: ["Diviner", false, []],
	
	FEAT_SPHERE_WAR: ["War sphere", false, []],
	FEAT_SPHERE_ASTRAL: ["Astral sphere", false, []],
	FEAT_SPHERE_LAW: ["Law sphere", false, []],
	
	FEAT_ENDURANT: ["Endurant", true, []],
	FEAT_TRAP_SPECIALIST: ["Trap specialist", true, []],
	FEAT_PYROMANCER: ["Pyromancer", true, []],
	FEAT_ARCANE_INITIATE: ["Arcane initiate", true, []],
	FEAT_DIVINE_SERVANT: ["Divine servant", true, []],
	FEAT_GREAT_MEMORY: ["Great memory", true, []],
	FEAT_INVOKER: ["Invoker", true, []],
	FEAT_TOUGH: ["Tough", true, []],
	FEAT_SHIELD_MASTER: ["Shield master", true, []],
	FEAT_SAVAGE_ATTACKER: ["Savge attacker", true, []],
	FEAT_THROWER: ["Thrower", true, []],
	FEAT_SCROLL_EXPERT: ["Scroll expert", true, []],
	FEAT_FIERCE: ["Fierce", true, []],
	FEAT_RIPOSTE: ["Riposte", true, []],
	
	FEAT_SKILLED: ["Skilled", true, [
		FEAT_SKILLED_COMBAT, FEAT_SKILLED_ARMOR, FEAT_SKILLED_EVOCATION,
		FEAT_SKILLED_ENCHANTMENT, FEAT_SKILLED_DIVINATION, FEAT_SKILLED_ABJURATION,
		FEAT_SKILLED_CONJURATION, FEAT_SKILLED_PHYSICS, FEAT_SKILLED_WILLPOWER,
		FEAT_SKILLED_PERCEPTION, FEAT_SKILLED_THIEVERY]],
	FEAT_SKILLED_COMBAT: ["Skilled: Combat", false, []],
	FEAT_SKILLED_ARMOR: ["Skilled: Armor", false, []],
	FEAT_SKILLED_EVOCATION: ["Skilled: Evocation", false, []],
	FEAT_SKILLED_ENCHANTMENT: ["Skilled: Enchantment", false, []],
	FEAT_SKILLED_DIVINATION: ["Skilled: Divination", false, []],
	FEAT_SKILLED_ABJURATION: ["Skilled: Abjuration", false, []],
	FEAT_SKILLED_CONJURATION: ["Skilled: Conjuration", false, []],
	FEAT_SKILLED_PHYSICS: ["Skilled: Physics", false, []],
	FEAT_SKILLED_WILLPOWER: ["Skilled: Willpower", false, []],
	FEAT_SKILLED_PERCEPTION: ["Skilled: Perception", false, []],
	FEAT_SKILLED_THIEVERY: ["Skilled: Thievery", false, []],
}

const featDescriptions = {
	FEAT_FIGHTER: "Reduces combat fatigue cost from 5 per turn to 4. +2 to PHY saves against injuries.",
	FEAT_THIEF: "Each skill point spent in Thievery or Perception awards 2 * instead of 1.",
	FEAT_MAGE: "Choose a specialist school (and a forbidden one), choosen school have 30% more uses.",
	FEAT_CLERIC: "Choose a sphere to increase your masteries and skills in magic shools.",
	FEAT_PALADIN: "+1 to CA when wearing 2H wepon, +1 damage per dice rolled when wearing 1H weapon.",
	FEAT_BARD: "Scrolls have a 20% chance not to disaperear when readed.",
	FEAT_DRUID: "+1 to all save rolls against spells.",
	FEAT_RANGER: "You have no malus to rolls when under 100 fatigue.",
	
	FEAT_ABJURER: 	"Grants:\n- Abjuration  *....\n- Divination  ...\n- Conjuration ...\n\nAbjuration spells have 30% more uses but Enchantment spells have 30% less.",
	FEAT_ENCHANTER: "Grants:\n- Enchantment *....\n- Conjuration ...\n- Abjuration  ...\n\nEnchantment spells have 30% more uses but Divination spells have 30% less.",
	FEAT_CONJURER: 	"Grants:\n- Conjuration *....\n- Enchantment ...\n- Divination  ...\n\nConjuration spells have 30% more uses but Abjuration spells have 30% less.",
	FEAT_DIVINER: 	"Grants:\n- Divination  *....\n- Abjuration  ...\n- Enchantment ...\n\nDivination spells have 30% more uses but Conjuration spells have 30% less.",
	
	FEAT_SPHERE_WAR:     "Grants:\n- Abjuration  *....\n- Enchantment ...",
	FEAT_SPHERE_ASTRAL:  "Grants:\n- Divination  *....\n- Conjuration ...",
	FEAT_SPHERE_LAW:     "Grants:\n- Enchantment *....\n- Divination  ...",
	
	FEAT_ENDURANT: "Increases maximum fatigue by 250.",
	FEAT_TRAP_SPECIALIST: "Grants:\n- +3 to search rolls to detect traps\n- +2 to saves for trap effects.",
	FEAT_PYROMANCER: "You ignore fire resistance and fire immunity when dealing damages with spells.",
	FEAT_ARCANE_INITIATE: "You learn a single spell form the arcane spell list (restricted by school level).",
	FEAT_DIVINE_SERVANT: "You learn a single spell form the divine spell list (restricted by school level).",
	FEAT_GREAT_MEMORY: "All you spells have 20% more uses (rounded down).",
	FEAT_INVOKER: "Conjured creatures attract much more enemies attention.",
	FEAT_TOUGH: "Grants:\n- 2 HP per level (retroactive)\n- +3 for PHY save rolls against injuries",
	FEAT_SHIELD_MASTER: "If you succeed a PHY save roll while using a shield you negate the effect instead of halving damages.",
	FEAT_SAVAGE_ATTACKER: "You have -1 AC but add 1 dice to your weapon damage dices.",
	FEAT_THROWER: "Throwing weapon always deal maximum damages.",
	FEAT_SCROLL_EXPERT: "Reading a scroll does not consume your turn anymore.",
	FEAT_FIERCE: "Reroll 1s on weapon damage dices when attacking.",
	FEAT_RIPOSTE: "When a melee attack miss by at least 3, make a free automatic attack with your weapon against the attacker.",
	
	FEAT_SKILLED: "Choose a skill, you gain one level of mastery and one skill level for that skill.",
	FEAT_SKILLED_COMBAT: "You gain one level of mastery and one skill level in Combat.",
	FEAT_SKILLED_ARMOR: "You gain one level of mastery and one skill level in Armor.",
	FEAT_SKILLED_EVOCATION: "You gain one level of mastery and one skill level in Evocation.",
	FEAT_SKILLED_ENCHANTMENT:"You gain one level of mastery and one skill level in Enchantment.",
	FEAT_SKILLED_DIVINATION: "You gain one level of mastery and one skill level in Divination.",
	FEAT_SKILLED_ABJURATION: "You gain one level of mastery and one skill level in Abjuration.",
	FEAT_SKILLED_CONJURATION: "You gain one level of mastery and one skill level in Conjuration.",
	FEAT_SKILLED_PHYSICS: "You gain one level of mastery and one skill level in PHY saves.",
	FEAT_SKILLED_WILLPOWER: "You gain one level of mastery and one skill level in WIL saves.",
	FEAT_SKILLED_PERCEPTION: "You gain one level of mastery and one skill level in Perception.",
	FEAT_SKILLED_THIEVERY: "You gain one level of mastery and one skill level in Thievery.",
}

# Traps
const TR_DART = 0

const TR_NAME = 0
const TR_TYPE = 1
const TR_ICON = 2
const traps = {
	0: ["Dart trap", TR_DART, 6],
}

const BIOME_DUNGEON = 0
const BIOME_CAVERN = 1
const BIOME_MINE = 2
const BIOME_CRYPT = 3
const BIOME_VOLCANO = 4
const BIOME_ABYSS = 5
const BIOME_TROLL_BOSS = 10

const BI_CR = 0
const BI_FLOORS = 1
const BI_CONNECT = 2
const BI_IS_BOSS = 3
const biomes = {
	BIOME_DUNGEON: 		[1, 5, [BIOME_CAVERN], false],
	BIOME_CAVERN: 		[2, 5, [BIOME_TROLL_BOSS], false],
	BIOME_TROLL_BOSS:	[2, 1, [], true]
}

const ENC_MONSTERS = 0
const ENC_MO_TYPE = 0
const ENC_MO_MIN = 1
const ENC_MO_MAX = 2
const ENC_IS_LOW = 1
const ENC_IS_RARE = 2
const encounters = {
	BIOME_DUNGEON: [
		[[[MO_GIANT_BAT, 1, 1]], true, false],
		[[[MO_GIANT_BAT, 2, 2]], true, true],
		[[[MO_GIANT_SNAKE, 1, 1]], true, false],
		[[[MO_LESSER_SKELETON, 1, 1]], true, false],
		[[[MO_GOBLIN, 1, 1]], true, true],
		[[[MO_LESSER_SKELETON, 2, 2]], false, false],
		[[[MO_GIANT_SNAKE, 3, 3]], false, true],
		[[[MO_GIANT_LEECH, 2, 4]], false, false],
		[[[MO_GOBLIN, 1, 1]], false, false],
		[[[MO_SPIDER, 1, 1]], false, false],
	],
	BIOME_CAVERN: [
		[[[MO_SHAMAN_GOBLIN, 1, 1], [MO_GOBLIN, 2, 4]], false, true],
		[[[MO_GOBLIN, 2, 3]], true, false],
		[[[MO_LESSER_SKELETON, 1, 4]], true, false],
		[[[MO_SPIDER, 1, 3]], false, true],
		[[[MO_GIANT_LEECH, 3, 5]], true, false],
		[[[MO_ZOMBIE, 1, 1]], true, false],
		[[[MO_ZOMBIE, 1, 1], [MO_LESSER_SKELETON, 1, 2]], false, false],
		[[[MO_SPIDER, 1, 1]], true, false],
	]
}

const ENC_RARE_DISMISS = 0.65
const ENC_BAD_CR_DISMISS = 0.75

func _ready():
	classesReader()
	monstersReader()
	weaponsReader()
	shieldsReader()
	armorsReader()
	potionsReader()
	scrollsReader()
	throwingsReader()
	spellsReader()
	enchantsReader()
