if (instance_exists(obj_Player) and state != "attacking" and state != "hurt" and state != "death" and state != "recall") {
	dist = point_distance(x,y, obj_Player.x, obj_Player.y)
	if dist < aggro_range{
		state = "chasing"
	}
	else{
		state = "wander"
		x_random = irandom_range(x-random_move_range, x+random_move_range)	
		y_random = irandom_range(y-random_move_range, y+random_move_range)
	}
}

alarm[0] = game_get_speed(gamespeed_fps) * scan_timer