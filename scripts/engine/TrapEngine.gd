extends Node

onready var effectScene = preload("res://scenes/Effect.tscn")

func playEffect(pos: Vector2, type: int):
	var effect = effectScene.instance()
	Ref.currentLevel.effects.add_child(effect)
	effect.play(pos, type)

func trigger(trap: Trap, entity):
	Ref.ui.writeTriggerTrap(trap.trapName)
	match trap.type:
		Data.TR_DART:
			entity.takeHit(null, [GeneralEngine.dmgDice(1, 4, 0, Data.DMG_SLASH)])
	GLOBAL.trapsByPos.erase(trap.pos)
	trap.disable()

func reveal(cell: Vector2):
	if !GLOBAL.trapsByPos.has(cell):
		return
	var trapId = GLOBAL.trapsByPos[cell]
	if !GLOBAL.traps[trapId][GLOBAL.TR_HIDDEN]:
		return
	instance_from_id(trapId).reveal()
	playEffect(cell, Effect.CIRCLE)
	Ref.ui.writeHiddenTrapDetected(trap.trapName)
