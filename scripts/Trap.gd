extends Node2D
class_name Trap

onready var sprite = get_node("Sprite")
onready var mask = get_node("Mask")

var pos: Vector2

func init(trapType: int, trapPos: Vector2, toHide: bool = true, toTrigger: bool = false):
	pos = trapPos
	position = pos * 9
	sprite.frame = Data.traps[trapType][Data.TR_ICON]
	sprite.visible = false
	mask.visible = false
	if !toHide:
		reveal()
	if toTrigger:
		disable()

func disable():
	sprite.frame += 1
	sprite.visible = true
	mask.visible = false

func reveal(playEffect: bool = true):
	sprite.visible = true
	mask.visible = false
