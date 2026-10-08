function scr_Inventory_Database(){
	// scr_ItemDatabase (call once at game start, store in a global map)
	global.itemDefs = ds_map_create();

	function item_define(_id, _name, _sprite, _maxStack, _consumable, _objectName, 
						_foodValue, _healthValue, _mana_value) {
		var _def = {
			id: _id,
			name: _name,
			sprite: _sprite,
			maxStack: _maxStack, 
			consumable: _consumable,
			objectName: _objectName,
			foodValue: _foodValue,
			healthValue: _healthValue,
			manaValue: _mana_value
		};
		ds_map_add(global.itemDefs, _id, _def);
		return _def;
	}

	item_define("potion", "Health Potion", spr_Item_Potion, 10, true, obj_Potion, 0, 30, 0);
	item_define("apple", "Apple", spr_Item_Mushroom, 4, true, obj_Apple, 10, 0, 0);
	item_define("bread", "Bread", spr_Item_Bread, 4, true, obj_Bread, 30, 0, 0);
	item_define("mushroom", "Mushroom", spr_Item_Apple, 4, true, obj_Mushroom, 15, 0, 0);
	item_define("chest", "Chest", spr_chest, 1, false, noone, 0, 0, 0);

}