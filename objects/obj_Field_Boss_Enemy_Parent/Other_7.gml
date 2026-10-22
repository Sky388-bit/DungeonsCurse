switch state{
	case "attacking":
		if instance_exists(obj_Player){
			if is_comboing{
				switch sprite_index{
					case attack1_anim:
						sprite_index = attack2_anim
						break
					
					case attack2_anim:
						sprite_index = attack3_anim
						break
					
					case attack3_anim:
						is_comboing = false
						is_attacking = false
						if x < fightbox_posx and x > fightbox_negx and y < fightbox_posy and y > fightbox_negy{
							state = "recall"
						}
						dist_to_player = point_distance(x,y, obj_Player.x, obj_Player.y)
						if dist_to_player <= attack_range{
							state = "attacking"
							sprite_index = choose(attack1_anim, attack2_anim, attack3_anim)
							image_index = 0
						}
						else if dist_to_player <= aggro_range{
							state = "chasing"	
						}
						else{
							state = "idle"	
						}
						break
						
				}
				
			}
			else{
				if is_attacking{
					is_attacking = false	
				}
				if x < fightbox_posx and x > fightbox_negx and y < fightbox_posy and y > fightbox_negy{
					state = "recall"
				}
				else{
					dist_to_player = point_distance(x,y, obj_Player.x, obj_Player.y)
					if dist_to_player <= attack_range{
						state = "attacking"
						sprite_index = choose(attack1_anim, attack2_anim, attack3_anim)
						image_index = 0
					}
					else if dist_to_player <= aggro_range{
						state = "chasing"	
					}
					else{
						state = "idle"	
					}
				}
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

