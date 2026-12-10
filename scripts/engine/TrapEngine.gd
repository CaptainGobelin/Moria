extends Node

onready var effectScene = preload("res://scenes/Effect.tscn")

func playEffect(pos: Vector2, type: int):
	var effect = effectScene.instance()
	Ref.currentLevel.effects.add_child(effect)
	effect.play(pos, type)

func trigger(cell: Vector2, entity):
	if !GLOBAL.trapsByPos.has(cell):
		return
	var trapId = GLOBAL.trapsByPos[cell]
	Ref.ui.writeTriggerTrap(Data.traps[GLOBAL.traps[trapId][GLOBAL.TR_TYPE]][Data.TR_NAME])
	match GLOBAL.traps[trapId][GLOBAL.TR_TYPE]:
		Data.TR_DART:
			entity.takeHit(null, [GeneralEngine.dmgDice(1, 4, 0, Data.DMG_SLASH)])
	GLOBAL.traps[trapId][GLOBAL.TR_HIDDEN] = false
	GLOBAL.traps[trapId][GLOBAL.TR_TRIGGERED] = true
	instance_from_id(trapId).disable()

func reveal(cell: Vector2):
	if !GLOBAL.trapsByPos.has(cell):
		return
	var trapId = GLOBAL.trapsByPos[cell]
	if !GLOBAL.traps[trapId][GLOBAL.TR_HIDDEN]:
		return
	GLOBAL.traps[trapId][GLOBAL.TR_HIDDEN] = false
	instance_from_id(trapId).reveal()
	playEffect(cell, Effect.CIRCLE)
	Ref.ui.writeHiddenTrapDetected(Data.traps[GLOBAL.traps[trapId][GLOBAL.TR_TYPE]][Data.TR_NAME])
