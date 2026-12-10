extends Node2D

class_name Game

export (int, "Normal, Fast, Tests, Dungeon, Menu, Debug, Generator report") var start = 0
export (int, "Fighter", "Thief", "Mage", "Cleric", "Paladin", "Bard", "Druid", "Ranger") var debugClass = 0
export (bool) var debugMode = false
export (int, "All", "Move", "Inventory", "Spells", "Chest", "Shortcuts") var tests = 0

onready var inventoryMenu = get_node("InventoryMenu")
onready var characterMenu = get_node("CharacterMenu")
onready var spellMenu = get_node("SpellMenu")
onready var chestMenu = get_node("ChestMenu")
onready var chooseClassMenu = get_node("ChooseClassMenu")
onready var chooseNameMenu = get_node("ChooseNameMenu")
onready var chooseSpellMenu = get_node("ChooseSpellMenu")
onready var chooseFeatMenu = get_node("ChooseFeatMenu")
onready var dungeonGenerator = get_node("Utils/DungeonGenerator_v2")
onready var pathfinder = get_node("Utils/Pathfinder")
onready var itemGenerator = get_node("Utils/ItemGenerator") as ItemGenerator
onready var pickupLootHandler = get_node("Utils/PickupLootHandler")
onready var spellHandler = get_node("Utils/SpellHandler")
onready var throwHandler = get_node("Utils/ThrowHandler")
onready var restHandler = get_node("Utils/RestHandler")
onready var saveSystem = get_node("Utils/SaveSystem")

var random_seed: int
var autoexplore = false setget setAutoExplore

func _ready():
	if debugMode:
		Ref.currentLevel.fog.visible = false
		Ref.currentLevel.shadows.visible = false
		Ref.currentLevel.debugLayer.visible = true
	if GLOBAL.startingMode != null:
		start = GLOBAL.startingMode
	if start == 4:
		get_tree().change_scene("res://scenes/UI/TitleScreen.tscn")
		return
	randomize()
	var randomSeed = randi()
	print("Seed: " + String(randomSeed))
	seed(randomSeed)
	Ref.game = self
	set_process_input(false)
	set_process(false)
	match start:
		0:
			chooseClassMenu.open()
		1:
			chooseClassMenu.close()
			Ref.character.init(Data.CL_FIGHTER)
			startGame()
		3:
			Ref.currentLevel.fog.visible = false
			Ref.currentLevel.shadows.visible = false
			Ref.character.init(debugClass)
			Ref.character.setPosition(dungeonGenerator.newFloor())
#			Ref.currentLevel.spawnMonster(Data.MO_BO_TROLL)
			set_process_input(true)
		5:
			chooseClassMenu.close()
			dungeonGenerator.biome = 4
			Ref.character.init(debugClass)
			Ref.character.skills.masteries = [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
			Ref.character.skills.skp = 50
			Ref.character.skills.ftp = 10
			startGame()
		6:
			dungeonGenerator.analyzer.generateReport()
		_:
			Ref.character.init(Data.CL_FIGHTER)
			startGame()

func _process(delta):
	if autoexplore:
		if not GLOBAL.targets.empty():
			setAutoExplore(false)
			return
		var dir = pathfinder.findNextStep(pathfinder.exploreMap, Ref.character.pos)
		if dir == null:
			pathfinder.dijkstraCompute()
			dir = pathfinder.findNextStep(pathfinder.exploreMap, Ref.character.pos)
			if dir == null:
				Ref.ui.writeNoAutoexplore()
				return
		Ref.character.moveAsync(dir)
	else:
		GeneralEngine.newTurn()

func setAutoExplore(value: bool):
	autoexplore = value
	set_process(autoexplore)
	if autoexplore:
		pathfinder.dijkstraCompute()

func setAutoPilot(targetCell: Vector2):
	autoexplore = true
	set_process(autoexplore)
	if autoexplore:
		pathfinder.dijkstraCompute(targetCell)

func startGame():
	WorldHandler.diffCR = 0.0
	match start:
		2:
			testFloor()
		5:
			testFloor()
			Ref.currentLevel.placeCharacter(Vector2(30, 10))
			Ref.currentLevel.spawnMonster(Data.MO_DUMMY_SUPER, Vector2(20, 4))
			Ref.currentLevel.spawnMonster(Data.MO_DUMMY_WEAK, Vector2(24, 4))
			dungeonGenerator.loadAllItems()
		_:
			WorldHandler.setLocation(1, Data.BIOME_DUNGEON)
#			WorldHandler.setLocation(1, Data.BIOME_TROLL_BOSS)
			newFloor()
	Ref.currentLevel.refresh_view()
	MasterInput.setMaster(self)
	GLOBAL.currentMode = GLOBAL.MODE_NORMAL
	if start == 2:
		Tests.runAll()

func nextFloor() -> bool:
	if !WorldHandler.getNextLocation():
		#TODO add a final screen
		return false
	newFloor()
	return true

func cleanFloor():
	#DEBUG
	Ref.currentLevel.get_node("Debug/Traps").clear()
	Ref.currentLevel.get_node("Debug/Secrets").clear()
	Ref.currentLevel.get_node("Debug/Enemies").clear()
	for s in Ref.currentLevel.secrets.get_children():
		s.free()
	GLOBAL.hiddenDoors.clear()
	GLOBAL.lockedDoors.clear()
	GLOBAL.testedDoors.clear()
	Ref.currentLevel.searched.clear()
	for i in range(GLOBAL.FLOOR_SIZE_X):
		Ref.currentLevel.searched.append([])
		for _j in range(GLOBAL.FLOOR_SIZE_Y):
			Ref.currentLevel.searched[i].append(false)
	for m in Ref.currentLevel.monsters.get_children():
		GLOBAL.monstersByPosition.erase(m.pos)
		m.free()
	for n in Ref.currentLevel.npcs.get_children():
		n.free()
	for c in Ref.currentLevel.chests.get_children():
		c.free()
	GLOBAL.clearChests()
	for t in Ref.currentLevel.traps.get_children():
		t.free()
	GLOBAL.clearTraps()
	for l in Ref.currentLevel.loots.get_children():
		l.free()
	for i in GLOBAL.itemsOnFloor.keys():
		GLOBAL.items.erase(i)
	GLOBAL.itemsOnFloor.clear()
	Ref.currentLevel.isBossRoom = false
	Ref.ui.bossBar.disable()
	setAutoExplore(false)

func testFloor():
	Ref.currentLevel.levelBuffer.flush()
	cleanFloor()
	dungeonGenerator.simpleFloor()
	Ref.currentLevel.initShadows()
	Ref.currentLevel.initSecrets()

func merchantFloor():
	Ref.currentLevel.levelBuffer.saveLevel()
	if Ref.currentLevel.levelBuffer.savedLevels.has("merchant"):
		Ref.currentLevel.levelBuffer.loadLevel("merchant")
	else:
		cleanFloor()
		var spawnPos = dungeonGenerator.newFloor(3)
		Ref.currentLevel.initShadows()
		Ref.currentLevel.initSecrets()
		Ref.currentLevel.placeCharacter(spawnPos)
		Ref.currentLevel.levelBuffer.currentLevel = "merchant"

func newFloor():
	Ref.currentLevel.levelBuffer.flush()
	cleanFloor()
	Ref.currentLevel.initShadows()
	var spawnPos: Vector2
	match WorldHandler.currentBiome:
		Data.BIOME_DUNGEON:
			spawnPos = dungeonGenerator.dungeonFloor()
		Data.BIOME_CAVERN:
			spawnPos = dungeonGenerator.cavernFloor()
		Data.BIOME_TROLL_BOSS:
			spawnPos = dungeonGenerator.trollFloor()
		_:
			spawnPos = dungeonGenerator.newFloor()
	Ref.currentLevel.initSecrets()
	Ref.currentLevel.placeCharacter(spawnPos)
	if not Ref.currentLevel.isBossRoom:
		for a in Ref.currentLevel.allies.get_children():
			var cell = Ref.character.getRandomCloseCell()
			if cell == null:
				a.die()
			else:
				a.setPosition(cell)
		for _i in range(max(0, randi() % 4 - 2)):
			Ref.currentLevel.createChest()
		for _i in range(1 + (randi() % 4)):
			Ref.currentLevel.dropItem()

func _input(event):
	if event.is_pressed() and autoexplore:
		setAutoExplore(false)
	elif (event.is_action_pressed("autoexplore")):
		if GLOBAL.targets.empty():
			setAutoExplore(not autoexplore)
		else:
			Ref.ui.writeNoAutoexploreMonsters()
			return
	for i in range(1, 10):
		if (event.is_action_released("shortcut" + String(i))):
			var item = Ref.character.shortcuts.getItem(i)
			if item != null:
				match Ref.character.shortcuts.shortcutsType[i]:
					GLOBAL.WP_TYPE:
						Ref.character.equipItem(item)
					GLOBAL.PO_TYPE:
						Ref.character.quaffPotion(item)
					GLOBAL.SC_TYPE:
						Ref.character.readScroll(item)
					GLOBAL.TH_TYPE:
						Ref.character.throw(item)
					GLOBAL.SP_TYPE:
						Ref.character.castSpell(item)
				return
	if (event.is_action_pressed("ui_up")):
		Ref.character.moveAsync(Vector2(0,-1))
	elif (event.is_action_pressed("ui_down")):
		Ref.character.moveAsync(Vector2(0,1))
	elif (event.is_action_pressed("ui_left")):
		Ref.character.moveAsync(Vector2(-1,0))
	elif (event.is_action_pressed("ui_right")):
		Ref.character.moveAsync(Vector2(1,0))
	elif (event.is_action_released("inventory")):
		inventoryMenu.open()
	elif (event.is_action_released("characterMenu")):
		characterMenu.open()
	elif (event.is_action_released("spellMenu")):
		spellMenu.open()
	elif (event.is_action_released("pickLoot")):
		pickupLootHandler.pickupLootAsync()
	elif (event.is_action_released("search")):
		Ref.character.search()
	elif event.is_action_released("rest"):
		restHandler.askrForRest()
	elif (event.is_action_released("debug_new_floor")):
		print("====================")
#		Ref.character.setPosition(dungeonGenerator.newFloor())
		nextFloor()
	elif (event.is_action_released("save")):
		saveSystem.saveGame()
	elif (event.is_action_released("load")):
		saveSystem.loadGame(Ref.character.stats.charName)
	elif (event.is_action_released("no")):
#		Ref.ui.bossBar.damage(1 + (randi() % 5))
		Ref.character.stats.xp += 7
#		Ref.character.takeHit(3)
#		Ref.ui.askForContinue(self)
#		var coroutineReturn = yield(Ref.ui, "coroutine_signal")
#		if coroutineReturn:
#			pass
	elif (event.is_action_released("yes")):
		Ref.ui.bossBar.damage(- 1 - (randi() % 5))
	elif (event.is_action_released("autopilot")):
		if !GLOBAL.targets.empty():
			Ref.ui.writeNoAutopilotMonsters()
			return
		var interests: Dictionary = Ref.currentLevel.getExploredFeatures()
		if not interests.empty():
			Ref.ui.writeAskAutopilotTarget(interests.keys())
			Ref.ui.askForChoice(interests.keys(), self)
			var coroutineReturn = yield(Ref.ui, "coroutine_signal")
			if coroutineReturn > 0:
				setAutoPilot(interests.values()[coroutineReturn-1])
		else:
			Ref.ui.writeNoAutopilotTargets()
	elif (event.is_action_released("autoattack")):
		Ref.character.attackClosestTarget()
