if instance_exists(obj_Player){
	dist = point_distance(x,y,obj_Player.x, obj_Player.y)
	if dist <10 and global.skeleton_key_picked_up{
		canOpen = true	
	}
	else{
		canOpen	= false	
	}
}