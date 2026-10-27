ds_list_add(obj_Player_Camera.depth_list, id);
if instance_exists(obj_Player){
	if obj_Player.x < fightbox_posx and obj_Player.x > fightbox_negx and obj_Player.y < fightbox_posy and obj_Player.y > fightbox_negy{
		player_in_arena = true
	}
	else{
		player_in_arena = false	
	}
}

switch state{
	case "wander":
		if not is_dying and not is_hurt{
			scr_Enemy_PathTo(x_random, y_random)
		}
		break
		
	case "idle":
		sprite_index = idle_anim
		break
		
	case "attacking":
		if not is_attacking and not is_dying and not is_hurt{
			is_attacking = true
			will_combo = irandom(1)
			if will_combo == 1{
				is_comboing = true
				sprite_index = attack1_anim
				mask_index = attack1_hitbox
			}
			else{
				attack_choice = choose(attack1_anim, attack2_anim,attack3_anim)
				if sprite_index == attack1_anim{
					mask_index = attack1_hitbox
				}
				else if sprite_index == attack2_anim{
					mask_index = attack2_hitbox
				}
				else{
					mask_index = attack3_hitbox	
				}
			}
			
		}
		break
		
	case "chasing":
		if instance_exists(obj_Player) and not is_dying and not is_hurt{
			if x < fightbox_posx and x > fightbox_negx and y < fightbox_posy and y > fightbox_negy{
				dist = point_distance(x, y, obj_Player.x, obj_Player.y)
				if dist > attack_range{
					scr_Enemy_PathTo(obj_Player.x,obj_Player.y)
				}
				else if abs(obj_Player.y - y) < 8{
					state = "attacking"
				}
				else{
					if image_xscale == 1{
						scr_Enemy_PathTo(obj_Player.x + 20,obj_Player.y)
					}
					else{
						scr_Enemy_PathTo(obj_Player.x - 20,obj_Player.y)
					}
				}
			}
			else{
				state = "recall"	
			}
		}
		break
		
	case "hurt":
		sprite_index = hit_anim
		
		break
		
	case "death":
		sprite_index = death_anim
		break
		
	case "recall":
		sprite_index = walk_anim
		if point_distance(x,y, spawn_point_x, spawn_point_y) < 15{
			state = "idle"
		}
		else{
			scr_Enemy_PathTo(spawn_point_x, spawn_point_y)
		}
		

}

if hit_cooldown_timer > 0{
	hit_cooldown_timer--
}
if (repath_timer > 0){
	repath_timer--
}