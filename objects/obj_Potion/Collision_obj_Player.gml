if(InventoryFindEmpty(obj_Inventory) != -1){
	InventoryAdd(obj_Inventory, "potion")
	instance_destroy()
}