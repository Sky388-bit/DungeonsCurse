if global.water_key_picked_up and global.fire_key_picked_up and global.gold_key_picked_up{
	canOpen = true
}
if instance_exists(obj_Player){
	dist = point_distance(x,y,obj_Player.x, obj_Player.y)
	if dist < 48{
		canInteract = true
	}
	else{
		canInteract = false	
	}
}
playerAtDoor = place_meeting(x, y, obj_Player)

