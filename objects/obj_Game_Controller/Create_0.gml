window_set_fullscreen(true)
global.puzzle_torch_solved = false
global.fire_key_picked_up = false
global.water_key_picked_up = false
global.gold_key_picked_up = false
global.skeleton_key_picked_up = false
global.textOpen = false

global.InventoryOpen = false

global.tutorial_key_picked_up = false

global.paused = false
if not instance_exists(obj_Inventory){
	instance_create_layer(x,y, "Player", obj_Inventory)	
}
scr_Inventory_Database()

game_set_speed(60, gamespeed_fps);

randomise()

