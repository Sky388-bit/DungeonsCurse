ds_list_add(obj_Player_Camera.depth_list, id);
audio_emitter_position(walkEmitter, x, y, 0)
var _walking = (state == "wander" or state == "chasing")
    and not is_dying and not is_hurt and not is_attacking;

if walkSnd != noone{
	if (_walking and not audio_is_playing(walkSoundId)) {
	    walkSoundId = audio_play_sound_on(walkEmitter, walkSnd, true, 5);
	}
	else if (not _walking and audio_is_playing(walkSoundId)) {
	    audio_stop_sound(walkSoundId);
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
			audio_stop_sound(walkSnd)
			if attackSnd != noone{
				pitch = random_range(0.9,1.1)
				audio_play_sound(attackSnd,1, false, 1, 0, pitch)
			}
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