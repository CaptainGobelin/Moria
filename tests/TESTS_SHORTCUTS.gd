extends Node

export var toTest = true

const tests = {
	0: [
		"Weapon shortcut",
		Vector2(10, 10),
		[
			["set_skill", Data.SK_COMBAT, 4],
			["spawn_weapon", Data.W_CLUB, null],		# 0
			["spawn_weapon", Data.W_DAGGER, null],		# 1
			["spawn_shield", Data.SH_BUCKLER, null],	# 2
			["spawn_shield", Data.SH_TARGE, null],		# 3
		],
		[
			"inventory",
			"assignShortcut", "shortcut1", "ui_accept", "ui_down",
			"assignShortcut", "shortcut2", "ui_accept", "ui_down",
			"assignShortcut", "shortcut3", "ui_accept", "ui_down",
			"assignShortcut", "shortcut4", "ui_accept", "ui_cancel",
			"shortcut1", ["assert_equiped", 0],
			"shortcut5", ["assert_equiped", 0],
			"shortcut2", ["assert_equiped", 1], ["assert_not_equiped", 0],
			"shortcut3", ["assert_equiped", 2],
			"shortcut4", ["assert_equiped", 3], ["assert_not_equiped", 2],
			"shortcut4", ["assert_equiped", 3],
			"inventory", "dropItem", "ui_cancel", ["assert_weapon_not_in_bag", 0],
			"shortcut1", ["assert_equiped", 1], ["assert_not_equiped", 0]
		]
	],
	1: [
		"Scroll shortcut",
		Vector2(10, 10),
		[
			["spawn_scroll", Data.SC_MAGIC_MISSILE, null],
			["spawn_monster", Data.MO_DUMMY, Vector2(20, 10)],
		],
		[
			"inventory", "ui_right", "ui_right",
			"assignShortcut", "shortcut1", "ui_accept", "ui_cancel",
			"shortcut1", ["assert_last_printed", "noTarget"], ["assert_scrolls_in_bag", 1],
			"ui_right", "ui_right", "ui_right",
			"shortcut2", ["assert_scrolls_in_bag", 1],
			"shortcut1", "wait", "wait", ["assert_scrolls_in_bag", 0],
			"fake_last_printed", "shortcut1", ["assert_last_printed", ""]
		]
	],
	2: [
		"Potion shortcut",
		Vector2(10, 10),
		[
			["spawn_potion", Data.PO_HEALING, null],
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right",
			"assignShortcut", "shortcut1", "ui_accept", "ui_cancel",
			"shortcut2", ["assert_potions_in_bag", 1],
			"shortcut1", ["assert_last_printed", "writeCharacterHeal"],
			["assert_potions_in_bag", 0],
			"fake_last_printed", "shortcut1", ["assert_last_printed", ""]
		]
	],
	3: [
		"Throwable shortcut",
		Vector2(10, 10),
		[
			["spawn_throwable", Data.TH_KNIFE, null],
			["spawn_monster", Data.MO_DUMMY, Vector2(20, 10)],
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right", "ui_right",
			"assignShortcut", "shortcut1", "ui_accept", "ui_cancel",
			"shortcut1", ["assert_last_printed", "noTarget"], ["assert_throwings_in_bag", 1],
			"ui_right", "ui_right", "ui_right",
			"shortcut2", ["assert_throwings_in_bag", 1],
			"shortcut1", "assert_target_mode", "ui_accept", "wait", "wait",
			["assert_throwings_in_bag", 0],
			"fake_last_printed", "shortcut1", ["assert_last_printed", ""]
		]
	],
	4: [
		"Invalid shortcut",
		Vector2(10, 10),
		[
			["spawn_armor", Data.A_LEATHER, null],
			["spawn_talisman", 0, null],
		],
		[
			"fake_last_printed",
			"inventory", "ui_right", "assignShortcut", "shortcut1",
			"ui_right", "ui_right", "ui_right", "ui_right", "assignShortcut", "shortcut2",
			"assert_inventory_mode", ["assert_last_printed", ""],
			["assert_no_shortcut", 1], ["assert_no_shortcut", 2],
			"ui_cancel"
		]
	],
}

func init():
	return

func assert_inventory_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_INVENTORY)

func assert_target_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_TARGET)

func assert_last_printed(testId: int, msg: String):
	assert(Ref.ui.lastPrinted == msg)

func assert_equiped(testId: int, id: int):
	var item = get_parent().spawnedItems[id]
	var current = Ref.character.inventory.currentWeapon
	assert(current.x == item or current.y == item)

func assert_not_equiped(testId: int, id: int):
	var item = get_parent().spawnedItems[id]
	var current = Ref.character.inventory.currentWeapon
	assert(current.x != item and current.y != item)

func assert_weapon_not_in_bag(testId: int, id: int):
	assert(not Ref.character.inventory.weapons.has(get_parent().spawnedItems[id]))

func assert_potions_in_bag(testId: int, count: int):
	assert(Ref.character.inventory.potions.size() == count)

func assert_scrolls_in_bag(testId: int, count: int):
	assert(Ref.character.inventory.scrolls.size() == count)

func assert_throwings_in_bag(testId: int, count: int):
	assert(Ref.character.inventory.throwings.size() == count)

func assert_no_shortcut(testId: int, key: int):
	assert(Ref.character.shortcuts.getItem(key) == null)
