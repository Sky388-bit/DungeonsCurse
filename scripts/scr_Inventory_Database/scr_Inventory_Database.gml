function scr_Inventory_Database(){
	// scr_ItemDatabase (call once at game start, store in a global map)
	global.itemDefs = ds_map_create();

	function item_define(_id, _name, _sprite, _maxStack, _consumable, _objectName) {
		var _def = {
			id: _id,
			name: _name,
			sprite: _sprite,
			maxStack: _maxStack, 
			consumable: _consumable,
			objectName: _objectName
		};
		ds_map_add(global.itemDefs, _id, _def);
		return _def;
	}

	item_define("potion", "Potion", spr_Item_Potion, 10, true, obj_Potion);
	item_define("chest", "Chest", spr_Chest_Empty, 1, false, noone);

}