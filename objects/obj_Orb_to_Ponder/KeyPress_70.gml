if canPickUp{
	if instance_exists(obj_Player){
		obj_Player.damage = 22
		global.orb_picked_up = true
	}
	startDialogue("Orb Picked Up")
	instance_destroy()
}