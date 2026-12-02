extends Node

export var toTest = true

const tests = {
	0: [
		"Pickup single item",
		Vector2(10, 10),
		[
			["spawn_weapon", 0, Vector2(11, 10)],
		],
		[["assert_one_loot", Vector2(11, 10)], "ui_right", "pickLoot",
		"assert_last_printed_pickup", ["assert_no_loot", Vector2(11, 10)],
		["assert_weapon_in_bag", 0]]
	],
	1: [
		"Pickup pile of single item",
		Vector2(10, 10),
		[
			["spawn_weapon", 0, Vector2(11, 10)],
			["spawn_weapon", 0, Vector2(11, 10)],
		],
		["ui_right", "pickLoot", "assert_choice_mode", "shortcut0",
		"assert_choice_mode", "shortcut3", "assert_choice_mode", "ui_cancel",
		"assert_normal_mode", ["assert_two_loots", Vector2(11, 10)],
		"pickLoot", "shortcut2", "assert_normal_mode", ["assert_weapon_in_bag", 1],
		["assert_one_loot", Vector2(11, 10)], "pickLoot",
		"assert_last_printed_pickup", ["assert_no_loot", Vector2(11, 10)],
		"assert_normal_mode", ["assert_weapon_in_bag", 0]]
	],
	2: [
		"Pickup stack of items",
		Vector2(10, 10),
		[
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
		],
		["ui_right", "pickLoot", "assert_number_mode", "shortcut0", "ui_accept",
		["assert_potions_in_bag", 0], "pickLoot", "shortcut3", "ui_accept",
		["assert_potions_in_bag", 3], "pickLoot", "shortcut2", "ui_accept",
		["assert_potions_in_bag", 5], ["assert_no_loot", Vector2(11, 10)]]
	],
	3: [
		"Item categories",
		Vector2(10, 10),
		[
			["spawn_weapon", 0, null],
			["spawn_shield", 0, null],
			["spawn_armor", 0, null],
			["spawn_armor", 10, null],
			["spawn_talisman", 0, null],
			["spawn_potion", 0, null],
			["spawn_scroll", 0, null],
			["spawn_throwable", 0, null],
		],
		[
			"inventory", ["assert_item_in_item_list", 0], ["assert_item_in_item_list", 1],
			"ui_right", ["assert_item_in_item_list", 2], ["assert_item_in_item_list", 3],
			"ui_right", ["assert_stackable_in_item_list", 6],
			"ui_right", ["assert_stackable_in_item_list", 5],
			"ui_right", ["assert_stackable_in_item_list", 7],
			"ui_right", ["assert_item_in_item_list", 4], "ui_right", "ui_cancel"
		]
	],
	4: [
		"Inventory scrolling",
		Vector2(10, 10),
		[
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
			["spawn_weapon", 0, null],
		],
		["inventory", ["assert_inventory_tab_size", 7],
		["assert_selected_item_index", 0], "ui_up", 
		["assert_selected_item_index", 5], "ui_down",
		["assert_selected_item_index", 0], "ui_down",
		["assert_selected_item_index", 1], "ui_cancel"]
	],
	5: [
		"Pickup lockpicks",
		Vector2(10, 10),
		[
			["spawn_lockpicks", Vector2(11, 10), 2],
			["spawn_lockpicks", Vector2(11, 10), 3],
		],
		["ui_right", "pickLoot", "assert_five_lockpicks", ["assert_no_loot", Vector2(11, 10)]]
	],
	6: [
		"Pickup golds",
		Vector2(10, 10),
		[
			["spawn_golds", Vector2(11, 10), 2],
			["spawn_golds", Vector2(11, 10), 3],
		],
		["ui_right", "pickLoot", "assert_five_golds", ["assert_no_loot", Vector2(11, 10)]]
	],
	7: [
		"Drop single item",
		Vector2(10, 10),
		[
			["spawn_weapon", Data.W_SHORTSWORD, null],	# 0
			["spawn_weapon", Data.W_SHORTSWORD, null],	# 1
		],
		[
			"inventory", "dropItem",
			"assert_last_printed_drop", ["assert_item_under_character", 0],
			["assert_weapon_not_in_bag", 0], "assert_inventory_mode",
			"fake_last_printed", "dropItem",
			"assert_last_printed_drop", ["assert_item_under_character", 1],
			["assert_weapon_not_in_bag", 1],
			"ui_cancel"
		]
	],
	8: [
		"Drop stackable items",
		Vector2(10, 10),
		[
			["spawn_potion", 0, null],
			["spawn_potion", 0, null],
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
			["spawn_potion", 0, Vector2(11, 10)],
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right",
			"dropItem", "dropItem", "ui_cancel",
			["assert_potions_in_bag", 0], ["assert_loots_under_character", 2],
			"assert_normal_mode", "ui_right", "pickLoot", "ui_accept", "ui_left",
			"inventory", "dropItem", "dropItem", "dropItem",
			["assert_potions_in_bag", 0], ["assert_loots_under_character", 5],
			"ui_cancel"
		]
	],
	9: [
		"Wear weapon",
		Vector2(10, 10),
		[
			["set_skill", Data.SK_COMBAT, 2],
			["spawn_weapon", Data.W_SHORTSWORD, null],		# 0: 2d4
			["spawn_shield", Data.SH_BUCKLER, null],		# 1: CA 1
			["spawn_weapon", Data.W_DAGGER, null],			# 2: 1d4
			["spawn_weapon", Data.W_FELLING_AXE, null],		# 3: 1d12, 2H
		],
		[
			"inventory",
			# Equip sword
			"ui_accept", ["assert_equiped", 0], ["assert_damage", Vector2(2, 4)],
			# Equip shield
			"ui_down", "ui_accept", ["assert_equiped", 1], ["assert_equiped", 0],
			["assert_ca", 1],
			# Equip dagger
			"ui_down", "ui_accept", ["assert_equiped", 2], ["assert_equiped", 1],
			["assert_damage", Vector2(1, 4)],
			# Drop equiped dagger (unarmed is 1d1)
			"dropItem", ["assert_damage", Vector2(1, 1)],
			["assert_weapon_not_in_bag", 2], ["assert_item_under_character", 2],
			# Equip 2H axe (the cursor stays on row 3, which is now the axe)
			"ui_accept", ["assert_equiped", 3], ["assert_equiped", 1],
			["assert_ca", 0], ["assert_damage", Vector2(1, 12)],
			# Remove 2H axe
			"ui_accept", ["assert_not_equiped", 3],
			["assert_damage", Vector2(1, 1)], ["assert_ca", 1],
			# Remove shield (down from the last row loops back to the top)
			"ui_down", "ui_down", "ui_accept", ["assert_not_equiped", 1],
			["assert_ca", 0],
			"ui_cancel"
		]
	],
	10: [
		"Wear armor",
		Vector2(10, 10),
		[
			["set_skill", Data.SK_ARMOR, 5],
			["spawn_armor", Data.A_LEATHER, null],	# 0: light armor, CA 4, prot 1
			["spawn_armor", Data.A_CAP, null],		# 1: light helmet, CA 0, prot 1
			["spawn_armor", Data.A_PLATE, null],	# 2: heavy armor, CA 5, prot 3
			["spawn_armor", Data.A_HELMET, null],	# 3: heavy helmet, CA 1, prot 1
		],
		[
			"inventory", "ui_right",
			# Equip light armor
			"ui_accept", ["assert_equiped", 0], ["assert_ca", 4], ["assert_prot", 1],
			# Equip light helmet
			"ui_down", "ui_accept", ["assert_equiped", 1], ["assert_equiped", 0],
			["assert_ca", 4], ["assert_prot", 2],
			# Equip heavy armor
			"ui_down", "ui_accept", ["assert_equiped", 2],
			["assert_ca", 5], ["assert_prot", 4],
			# Equip heavy helmet
			"ui_down", "ui_accept", ["assert_equiped", 3],
			["assert_ca", 5], ["assert_prot", 5],
			# Drop heavy helmet
			"dropItem", ["assert_not_equiped", 3],
			["assert_ca", 5], ["assert_prot", 3],
			"ui_cancel"
		]
	],
	11: [
		"Wear talisman",
		Vector2(10, 10),
		[
			["spawn_enchanted_talisman", 0, Data.ENCH_FIRE_RESIST_1],	# 0: talisman 1
			["spawn_enchanted_talisman", 1, Data.ENCH_POIS_RESIST_1],	# 1: talisman 2
			["spawn_enchanted_talisman", 3, Data.ENCH_MIND],			# 2: talisman 3
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right", "ui_right", "ui_right",
			# Equip 1
			"ui_accept", ["assert_equiped", 0], ["assert_buff", 0],
			# Equip 2
			"ui_down", "ui_accept", ["assert_equiped", 0], ["assert_equiped", 1],
			["assert_buff", 0], ["assert_buff", 1],
			# Equip 3
			"ui_down", "ui_accept", ["assert_equiped", 1], ["assert_equiped", 2],
			["assert_buff", 1], ["assert_buff", 2], ["assert_no_buff", 0],
			# Unequip 3
			"ui_accept", ["assert_not_equiped", 2], ["assert_no_buff", 2],
			# Equip 1 (down from the last row loops back to the top)
			"ui_down", "ui_accept", ["assert_equiped", 0], ["assert_equiped", 1],
			["assert_buff", 0], ["assert_buff", 1],
			# Drop 1
			"dropItem", ["assert_not_equiped", 0], ["assert_no_buff", 0],
			"ui_cancel"
		]
	],
	12: [
		"Quaff potion",
		Vector2(10, 10),
		[
			["spawn_potion", 0, Vector2(11, 10)],
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right", "quaffPotion",
			"assert_last_printed_null", "assert_inventory_mode", "ui_cancel",
			"ui_right", "pickLoot", "inventory", "quaffPotion",
			"assert_last_printed_quaffed", "ui_cancel"
		]
	],
	13: [
		"Read scroll",
		Vector2(10, 10),
		[
			["spawn_scroll", 1, Vector2(11, 10)],
			["spawn_monster", Data.MO_DUMMY, Vector2(11, 6)],
		],
		[
			"inventory", "ui_right", "ui_right", "readScroll",
			"assert_last_printed_null", "assert_inventory_mode", "ui_cancel",
			"ui_right", "pickLoot", "inventory",
			#"readScroll", TODO re-enable when target scroll exist
			#"assert_target_mode",
			"ui_cancel"
		]
	],
	14: [
		"Throw item",
		Vector2(10, 10),
		[
			["spawn_throwable", 0, Vector2(11, 10)],
			["spawn_monster", Data.MO_DUMMY, Vector2(11, 6)],
		],
		[
			"inventory", "ui_right", "ui_right", "ui_right", "ui_right", "throw",
			"assert_last_printed_null", "assert_inventory_mode", "ui_cancel",
			"ui_right", "pickLoot", "inventory", "throw",
			"assert_target_mode", "ui_cancel"
		]
	],
}

func init():
	return

func assert_choice_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_CHOICE)

func assert_number_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_NUMBER)

func assert_target_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_TARGET)

func assert_normal_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_NORMAL)

func assert_inventory_mode(testId: int):
	assert(GLOBAL.currentMode == GLOBAL.MODE_INVENTORY)

func assert_no_move(testId: int):
	assert(Ref.character.pos == tests[testId][get_parent().TEST_POS])

func assert_last_printed_pickup(testId: int):
	assert(Ref.ui.lastPrinted == "writePickupLoot")

func assert_last_printed_quaffed(testId: int):
	assert(Ref.ui.lastPrinted == "writeCharacterHeal")

func assert_last_printed_null(testId: int):
	assert(Ref.ui.lastPrinted == "")

func assert_selected_item_index(testId: int, index: int):
	assert(Ref.game.inventoryMenu.itemList.currentIndex == index)

func assert_no_loot(testId: int, cell: Vector2):
	assert(not GLOBAL.itemsOnFloor.has(cell))

func assert_one_loot(testId: int, cell: Vector2):
	assert(GLOBAL.itemsOnFloor[cell][GLOBAL.FLOOR_IDS].size() == 1)

func assert_two_loots(testId: int, cell: Vector2):
	assert(GLOBAL.itemsOnFloor[cell][GLOBAL.FLOOR_IDS].size() == 2)

func assert_weapon_in_bag(testId: int, id: int):
	assert(Ref.character.inventory.weapons.has(get_parent().spawnedItems[id]))

func assert_weapon_not_in_bag(testId: int, id: int):
	assert(not Ref.character.inventory.weapons.has(get_parent().spawnedItems[id]))

func assert_last_printed_drop(testId: int):
	assert(Ref.ui.lastPrinted == "writeDropItem")

func assert_item_under_character(testId: int, id: int):
	var cell = Ref.character.pos
	assert(GLOBAL.itemsOnFloor.has(cell))
	assert(GLOBAL.itemsOnFloor[cell][GLOBAL.FLOOR_IDS].has(get_parent().spawnedItems[id]))

func assert_loots_under_character(testId: int, count: int):
	var cell = Ref.character.pos
	assert(GLOBAL.itemsOnFloor.has(cell))
	assert(GLOBAL.itemsOnFloor[cell][GLOBAL.FLOOR_IDS].size() == count)

func assert_equiped(testId: int, id: int):
	assert(isEquiped(get_parent().spawnedItems[id]))

func assert_not_equiped(testId: int, id: int):
	assert(not isEquiped(get_parent().spawnedItems[id]))

func assert_damage(testId: int, dice: Vector2):
	assert(Ref.character.stats.dmgDices[0].dice.n == dice.x)
	assert(Ref.character.stats.dmgDices[0].dice.d == dice.y)

func assert_ca(testId: int, value: int):
	assert(Ref.character.stats.ca == value)

func assert_prot(testId: int, value: int):
	assert(Ref.character.stats.prot == value)

func assert_buff(testId: int, id: int):
	assert(Ref.character.enchants.has(get_parent().spawnedItems[id]))

func assert_no_buff(testId: int, id: int):
	assert(not Ref.character.enchants.has(get_parent().spawnedItems[id]))

func isEquiped(itemId: int) -> bool:
	var inventory = Ref.character.inventory
	for slots in [inventory.currentWeapon, inventory.currentArmor, inventory.currentTalismans]:
		if slots.x == itemId or slots.y == itemId:
			return true
	return false

func assert_potions_in_bag(testId: int, count: int):
	assert(Ref.character.inventory.potions.size() == count)

func assert_inventory_tab_size(testId: int, size: int):
	assert(Ref.game.inventoryMenu.itemList.currentItems.size() == size)

func assert_five_lockpicks(testId: int):
	assert(Ref.character.inventory.lockpicks == 5)

func assert_five_golds(testId: int):
	assert(Ref.character.inventory.golds == 5)

func assert_item_in_item_list(testId:int, id: int):
	var result = false
	for item in Ref.game.inventoryMenu.itemList.currentItems:
		if item[1] == id:
			result = true
	assert(result)

func assert_stackable_in_item_list(testId:int, id: int):
	var result = false
	for item in Ref.game.inventoryMenu.itemList.currentItems:
		if item[4][0] == id:
			result = true
	assert(result)
