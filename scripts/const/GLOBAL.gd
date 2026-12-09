extends Node

const lootScene = preload("res://scenes/Loot.tscn")

var startingMode = null

# Game modes
const MODE_NONE = 0
const MODE_NORMAL = 1
const MODE_TARGET = 10
const MODE_CHOICE = 11
const MODE_YESNO = 12
const MODE_NUMBER = 13
const MODE_DIRECT = 14
const MODE_INVENTORY = 20
const MODE_SPELL = 21
const MODE_CHEST = 30

var currentMode: int = MODE_NONE

# Dungeon
const FLOOR_SIZE_X = 37
const FLOOR_SIZE_Y = 19
const FULLNESS_THRESHOLD = 0.44
const DOOR_REDUCTION_RATIO = 0.65
const HIDDEN_DOORS_RATIO = 0.16
const LOCKED_DOORS_RATIO = 0.2
const TRAPPED_ROOMS_RATIO = 0.2
const TRAPS_PER_ROOM = 3
const LOOTS_PER_TREASURE = 4

# Cells
const WALL_ID = 1
const DOOR_ID = 2
const PILLAR_ID = 3
const FLOOR_ID = 4
const GRID_ID = 5
const PASS_ID = 6

# Character
const VIEW_RANGE = 8
const CHAR_SKILLS = 0
const CHAR_FEATS = 1
const CHAR_STATUSES = 2

# DCs
const DC_PER_TRAP = 4
const DC_PER_DOOR = 5
const DC_LOCK_CHEST = 5
const DC_LOCK_DOOR = 4

# Inventory
const INV_WEAPONS = 0
const INV_ARMORS = 1
const INV_SCROLLS = 2
const INV_POTIONS = 3
const INV_THROWINGS = 4
const INV_TALISMANS = 5

# Items
const WP_TYPE = 0
const AR_TYPE = 1
const PO_TYPE = 2
const TA_TYPE = 3
const TH_TYPE = 4
const SC_TYPE = 5
const LO_TYPE = 6
const GO_TYPE = 7
const SP_TYPE = 8

const SUB_WP = 1000
const SUB_SH = 1001
const SUB_HE = 1002
const SUB_AR = 1003
const SUB_TH = 1004
const SUB_BOMB = 1005

const IT_TYPE = 0
const IT_NAME = 1
const IT_ICON = 2
const IT_DMG = 3
const IT_HIT = 4
const IT_SUBTYPE = 5
# 2H is true for 2 handed weapon or helmets
const IT_2H = 6
const IT_CA = 7
const IT_PROT = 8
# Special is enchants, talisman effect, scroll spell, quantity or potion effect
const IT_SPEC = 9
# Skill is for weapon and armor to see if you can use it
const IT_SKILL = 10
const IT_BASE = 11
const IT_STACK = 12
var items: Dictionary = {}

# Index is pos content is a list of item ID
const FLOOR_IDS = 0
const FLOOR_INST = 1
const FLOOR_EXP = 2
const FLOOR_TO_SELL = 3
const FLOOR_PRICE = 4
const FLOOR_RENEWABLE = 5
var itemsOnFloor: Dictionary = {}

func getItemList(cell: Vector2) -> Dictionary:
	if !itemsOnFloor.has(cell):
		return {}
	var result = {}
	for idx in itemsOnFloor[cell][FLOOR_IDS]:
		var stackId = items[idx][IT_STACK]
		if stackId == null:
			stackId = 10000 + idx
		if result.has(stackId):
			result[stackId].append(idx)
		else:
			result[stackId] = [idx]
	return result

func isForSell(cell: Vector2) -> bool:
	if !itemsOnFloor.has(cell):
		return false
	return itemsOnFloor[cell][FLOOR_TO_SELL]

func dropItemOnFloor(idx: int, cell: Vector2, toSell: bool = false, price: int = 1, renewable: bool = false):
	if not toSell and isForSell(cell):
		return dropItemOnFloor(idx, cell + Utils.chooseRandom(Utils.neighbours), toSell, price, renewable)
	if itemsOnFloor.has(cell):
		if items[idx][IT_TYPE] == LO_TYPE or items[idx][IT_TYPE] == GO_TYPE:
			for i in itemsOnFloor[cell][FLOOR_IDS]:
				if items[i][IT_TYPE] == items[idx][IT_TYPE]:
					items[i][IT_SPEC] += items[idx][IT_SPEC]
					items.erase(idx)
					return
		itemsOnFloor[cell][FLOOR_IDS].append(idx)
		var scene = instance_from_id(itemsOnFloor[cell][FLOOR_INST])
		scene.refreshSprite(itemsOnFloor[cell][FLOOR_IDS])
	else:
		var loot = lootScene.instance()
		Ref.currentLevel.loots.add_child(loot)
		loot.init(cell)
		itemsOnFloor[cell] = [[idx], loot.get_instance_id(), false, toSell, price, renewable]
		loot.refreshSprite([idx])

func removeItemFromFloor(idx: int):
	for cell in itemsOnFloor.keys():
		if itemsOnFloor[cell][FLOOR_IDS].has(idx):
			itemsOnFloor[cell][FLOOR_IDS].erase(idx)
			if itemsOnFloor[cell][FLOOR_IDS].size() == 0:
				var scene = instance_from_id(itemsOnFloor[cell][FLOOR_INST])
				scene.queue_free()
				itemsOnFloor.erase(cell)
				break
			else:
				var scene = instance_from_id(itemsOnFloor[cell][FLOOR_INST])
				scene.refreshSprite(itemsOnFloor[cell][FLOOR_IDS])

# Chests
const CH_POS = 0
const CH_CONTENT = 1
const CH_OPENED = 2
const CH_LOCKED = 3
var chests: Dictionary = {}
# Index is pos, content is the chest ID
var chestByPos: Dictionary = {}

func addChest(id: int, chest: Array):
	assert(!chests.has(id))
	assert(!chestByPos.has(chest[CH_POS]))
	chests[id] = chest
	chestByPos[chest[CH_POS]] = id

func removeChest(id: int):
	assert(chests.has(id))
	assert(chestByPos.get(chests[id][CH_POS]) == id)
	chestByPos.erase(chests[id][CH_POS])
	chests.erase(id)

func clearChests():
	chests.clear()
	chestByPos.clear()

func getChestByPos(cell: Vector2):
	if !chestByPos.has(cell):
		return null
	return chests[chestByPos[cell]]

# Statuses
const ST_NAME = 0
const ST_ICON = 1
const ST_TURNS = 2
const ST_TIMING = 3
const TIMING_TIMER = 0
const TIMING_FLOOR = 1
const TIMING_REST = 2
const TIMING_UNDEF = 3
const ST_TYPE = 4
const ST_RANK = 5
const ST_ID = 6
const ST_HIDDEN = 7
const ST_BONUS = 8
const ST_DISPEL = 9
var statuses: Dictionary = {}

# Traps
const TR_POS = 0
const TR_TYPE = 1
const TR_NAME = 2
const TR_HIDDEN = 3
const TR_TRIGGERED = 4
var traps: Dictionary = {}
var trapsByPos: Dictionary = {}

func addTrap(id: int, trap: Array):
	assert(!traps.has(id))
	assert(!trapsByPos.has(trap[TR_POS]))
	traps[id] = trap
	trapsByPos[trap[TR_POS]] = id

func removeTrap(id: int):
	assert(traps.has(id))
	assert(trapsByPos.get(traps[id][TR_POS]) == id)
	trapsByPos.erase(traps[id][TR_POS])
	traps.erase(id)

func clearTraps():
	traps.clear()
	trapsByPos.clear()

func getTrapByPos(cell: Vector2):
	if !trapsByPos.has(cell):
		return null
	return traps[trapsByPos[cell]]

# Doors
var hiddenDoors: Array = []
var lockedDoors: Array = []
var testedDoors: Array = []

func testDoor(pos: Vector2):
	if testedDoors.has(pos):
		return
	testedDoors.append(pos)
	Ref.game.pathfinder.dijkstraCompute()

# Monsters
const bossCells: Array = [Vector2(0, 0), Vector2(0, 1), Vector2(1, 0), Vector2(1, 1)]

var targets: Dictionary = {}

var monstersByPosition: Dictionary = {}

func getMonsterByPos(cell: Vector2) -> Monster:
	if !monstersByPosition.has(cell):
		return null
	return instance_from_id(monstersByPosition[cell]) as Monster

func getAllTargets(origin: Vector2, cells: Array) -> Array:
	var result: Array = []
	for m in Ref.currentLevel.monsters.get_children():
		if m.isBoss:
			for vd in bossCells:
				if not result.has(m) and cells.has(m.pos + vd - origin):
					result.append(m)
		elif cells.has(m.pos - origin):
			result.append(m)
	for a in Ref.currentLevel.allies.get_children():
		if cells.has(a.pos - origin):
			result.append(a)
	if cells.has(Ref.character.pos - origin):
		result.append(Ref.character)
	return result
