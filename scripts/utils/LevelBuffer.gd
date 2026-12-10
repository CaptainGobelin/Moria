extends Node

var currentLevel = "main"
var savedLevels: Dictionary = {}

func flush():
	savedLevels.clear()

func saveLevel():
	var result = {}
	result["map"] = Ref.game.saveSystem.saveMap().duplicate(true)
	result["monsters"] = Ref.game.saveSystem.saveMonsters().duplicate(true)
	result["npcs"] = Ref.game.saveSystem.saveNpcs().duplicate(true)
	result["globals"] = Ref.game.saveSystem.saveGlobals().duplicate(true)
	result["pos"] = Ref.character.pos
	savedLevels[currentLevel] = result

func loadLevel(level: String):
	Ref.game.saveSystem.idMap.clear()
	Ref.game.cleanFloor()
	for monster in Ref.currentLevel.allies.get_children():
		Ref.game.saveSystem.idMap[monster.get_instance_id()] = monster.get_instance_id()
	Ref.game.saveSystem.loadGlobals(savedLevels[level]["globals"].duplicate(true))
	Ref.game.saveSystem.loadMap(savedLevels[level]["map"].duplicate(true))
	Ref.game.saveSystem.loadMonsters(savedLevels[level]["monsters"].duplicate(true))
	Ref.game.saveSystem.remapTargets()
	Ref.game.saveSystem.loadNpcs(savedLevels[level]["npcs"].duplicate(true))
	Ref.character.setPosition(savedLevels[level]["pos"])
	Ref.game.saveSystem.idMap.clear()
	savedLevels.erase(level)
	currentLevel = level
