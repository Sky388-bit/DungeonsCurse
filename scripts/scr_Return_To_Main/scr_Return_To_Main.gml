function scr_Return_To_Main(){
	application_surface_draw_enable(true)
	surface_resize(application_surface, 320, 180)
	global.paused = false
	global.PlayerHealth = 100
	if instance_exists(obj_Inventory){
		obj_Inventory.inventory	= array_create(INVENTORY_SLOTS, -1)
	}
	room_goto(Main_Menu_2)
}