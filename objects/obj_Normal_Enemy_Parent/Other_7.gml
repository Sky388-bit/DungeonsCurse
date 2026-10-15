switch state{
	case "attacking":
		if instance_exists(obj_Player){
			if is_attacking{
				is_attacking = false	
			}
			dist_to_player = point_distance(x,y, obj_Player.x, obj_Player.y)
			if dist_to_player <= attack_range{
				state = "attacking"
				sprite_index = choose(attack1_anim, attack2_anim)
				image_index = 0
			}
			else if dist_to_player <= aggro_range{
				state = "chasing"	
			}
			else{
				state = "idle"	
			}
		}
		break
	case "hurt":
		is_hurt = false
		state = "chasing"
		break
	
	case "death":
		image_speed = 0
		image_index = image_number - 1
		alarm[1] = game_get_speed(gamespeed_fps) * 10
		break
}

