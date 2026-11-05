if instance_exists(obj_Player){
	dist = point_distance(x,y,obj_Player.x, obj_Player.y)
	
	if dist <48{
		canInteract = true
		if global.skeleton_key_picked_up{
			canOpen = true		
		}
		else if room == Tutorial_6{
			canOpen = true	
		}
	}
	else{
		canInteract = false
		canOpen	= false	
	}
}