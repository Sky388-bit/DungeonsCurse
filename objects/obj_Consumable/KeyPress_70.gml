if canPickUp{
	if(InventoryFindEmpty(obj_Inventory) != -1){
		InventoryAdd(obj_Inventory, item_name)
		instance_destroy()
	}
}