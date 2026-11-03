if global.InventoryOpen{
	global.InventoryOpen = false
}
else{
	if not global.paused{
		pause()
		instance_create_layer(0,0,"Doors",obj_Pause_Menu)
	}
	else {
		with obj_Pause_Menu{
			instance_destroy()	
		}
	}
}