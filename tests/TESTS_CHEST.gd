extends Node

export var toTest = true

const tests = {
	0: [
		"Open and loot chest",
		Vector2(10, 10),
		[
			["spawn_chest", Vector2(11, 10), false],
		],
		[
			"ui_right", "yes", "wait", "wait", "assert_chest_mode",
			["assert_item_displayed", 0], ["assert_item_displayed", 1],
			["assert_item_displayed", 2],
			"ui_accept", ["assert_weapon_in_bag", 0], ["assert_item_not_displayed", 0],
			"ui_accept", "ui_accept",
			["assert_item_not_displayed", 1], ["assert_item_not_displayed", 2],
			"ui_cancel", ["assert_no_chest", Vector2(11, 10)],
			["assert_no_loot", Vector2(11, 10)]
		]
	],
	1: [
		"Fail lockpicking a chest",
		Vector2(10, 10),
		[
			["spawn_chest", Vector2(11, 10), true],
			["set_lockpicks", 1],
			["fake_dice", 1],
		],
		[
			"ui_right", "yes", "assert_normal_mode", "assert_no_lockpicks",
			["assert_chest_locked", Vector2(11, 10)]
		]
	],
	2: [
		"Lockpick a chest",
		Vector2(10, 10),
		[
			["spawn_chest", Vector2(11, 10), true],
			["set_lockpicks", 1],
			["fake_dice", 6],
		],
		[
			"ui_right", "yes", "wait", "wait", "assert_chest_mode",
			"assert_one_lockpicks", ["assert_chest_unlocked", Vector2(11, 10)],
			"ui_cancel"
		]
	],
}

func init():
	return

func assert_chest_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_CHEST)

func assert_normal_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_NORMAL)

func assert_no_lockpicks(testId: int):
	assert(Ref.character.inventory.lockpicks == 0)

func assert_one_lockpicks(testId: int):
	assert(Ref.character.inventory.lockpicks == 1)

func assert_weapon_in_bag(testId: int, id: int):
	assert(Ref.character.inventory.weapons.has(get_parent().spawnedItems[id]))

func assert_no_loot(testId: int, cell: Vector2):
	assert(not GLOBAL.itemsOnFloor.has(cell))

func assert_no_chest(testId: int, cell: Vector2):
	assert(GLOBAL.getChestByPos(cell) == null)

func assert_chest_locked(testId: int, cell: Vector2):
	assert(GLOBAL.getChestByPos(cell)[GLOBAL.CH_LOCKED] > 0)

func assert_chest_unlocked(testId: int, cell: Vector2):
	assert(GLOBAL.getChestByPos(cell)[GLOBAL.CH_LOCKED] == 0)

func assert_item_displayed(testId: int, id: int):
	var result = false
	for item in Ref.game.chestMenu.items.currentItems:
		if item[1] == get_parent().spawnedItems[id]:
			result = true
	assert(result)

func assert_item_not_displayed(testId: int, id: int):
	for item in Ref.game.chestMenu.items.currentItems:
		assert(item[1] != get_parent().spawnedItems[id])
