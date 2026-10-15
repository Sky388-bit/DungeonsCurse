ds_list_add(obj_Player_Camera.depth_list, id);
show_debug_message(object_get_name(object_index) + " added, list size = " + string(ds_list_size(obj_Player_Camera.depth_list)))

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
			attack_choice = irandom(1)
			if attack_choice == 0{
				sprite_index = attack1_anim
			}
			else{
				sprite_index = attack2_anim	
			}
		}
		break
		
	case "chasing":
		if instance_exists(obj_Player) and not is_dying and not is_hurt{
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
		break
		
	case "hurt":
		sprite_index = hit_anim
		
		break
		
	case "death":
		sprite_index = death_anim
		break
}

if hit_cooldown_timer > 0{
	hit_cooldown_timer--
}
if (repath_timer > 0){
	repath_timer--
}