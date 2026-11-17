if canPickUp{
	if instance_exists(obj_Player){
		obj_Player.move_spd = 1.7
		global.boots_picked_up = true
	}
	startDialogue("Boots Picked Up")
	instance_destroy()
}