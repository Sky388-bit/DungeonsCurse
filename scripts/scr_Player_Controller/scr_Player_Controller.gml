function scr_Player_Controller(move_spd){
	//Variable Declaration
	#region
	var _key_right = keyboard_check(ord("D"))
	var _key_left = keyboard_check(ord("A"))
	var _key_up = keyboard_check(ord("W"))
	var _key_down = keyboard_check(ord("S"))
	var _key_attack_melee = mouse_check_button(mb_left)
	var _key_attack_ranged = mouse_check_button(mb_right)
	
	var _scale = window_get_width() / 480
	var mx = camera_get_view_x(view_camera[0]) + (window_mouse_get_x() / _scale)
	var my = camera_get_view_y(view_camera[0]) + (window_mouse_get_y() / _scale)
	var _move_x = _key_right - _key_left
	var _move_y = _key_down - _key_up
	
	#endregion
	if isHit {
		isWalking = false
		audio_stop_sound(snd_Player_Walk)
		isHit = false
		if !hurt_anim {
			hurt_anim = true
			playerAttacking = false
			is_dashing = false
			canHit = true
			dash_x = 0
			dash_y = 0
			image_index = 0
			image_speed = 1

			if next_sprite == spr_Idle_East_Player{
				sprite_index = spr_Player_Hit_East
			}
			else if next_sprite == spr_Idle_West_Player{
				sprite_index = spr_Player_Hit_West
			}
			else if next_sprite == spr_Idle_North_Player{
				sprite_index = spr_Player_Hit_North
			}
			else{
				sprite_index = spr_Player_Hit_South
			}
		}
	}
	if hurt_anim {
		x_spd = 0
		y_spd = 0
		exit
	}
	
	//Melee Attack
	if _key_attack_melee and canHit and global.InventoryOpen == false and not isHit{
		isWalking = false
		//global.PlayerMana -= 10
		x_spd = 0
		y_spd = 0
		dash_x = 0
		dash_y = 0
		canHit = false
		shielding = false
		playerAttacking = true

		mouse_dir = point_direction(x, y, mx, my)
		audio_stop_sound(snd_Player_Walk)
		pitch = random_range(0.8,1.2)
		audio_play_sound(snd_Player_Attack, 4, false,1,0,pitch)
		if mouse_dir >= 45 and mouse_dir < 135{
			sprite_index = spr_Player_Melee_North
			next_sprite = spr_Idle_North_Player
		}
		else if mouse_dir >= 135 and mouse_dir < 225{
			sprite_index = spr_Player_Melee_West
			next_sprite = spr_Idle_West_Player
		}
		else if mouse_dir >= 225 and mouse_dir < 315{
			sprite_index = spr_Player_Melee_South
			next_sprite = spr_Idle_South_Player
		}
		else if mouse_dir >= 315 or mouse_dir < 45{
			sprite_index = spr_Player_Melee_East
			next_sprite = spr_Idle_East_Player
		}
		
		image_index = 0
		image_speed = 1
		
	}
	
	//Shield
	if _key_attack_ranged and not playerAttacking and global.InventoryOpen == false and global.PlayerMana >= 5 and not isHit{
		x_spd = 0
		y_spd = 0
		dash_x = 0
		dash_y = 0
		canHit = false
		playerAttacking = false
		
		shielding = true
	}
	
	if mouse_check_button_released(mb_right){
		shielding = false	
		canHit = true
	}
	
	//Dash
	#region
	if keyboard_check(vk_space) and (_move_x != 0 or _move_y != 0) and dash_cooldown_timer <=0 and not playerAttacking
	and global.PlayerStamina >20 and not isHit{
		audio_stop_sound(snd_Player_Walk)
		
		audio_play_sound(snd_Player_Dash, 5, false)
		isWalking = false
		global.PlayerStamina = clamp(global.PlayerStamina - 18, 0 , 100)
		is_dashing = true
		shielding = false
		dash_timer = dash_duration
		dash_cooldown_timer = dash_cooldown
		var len = point_distance(0, 0, _move_x, _move_y)
		
		dash_x = (_move_x / len) * dash_speed
		dash_y = (_move_y / len) * dash_speed
	}
	
	if (is_dashing) {
		x_spd = dash_x;
		y_spd = dash_y;

		dash_timer -= 1;
		if (dash_timer <= 0) {
			is_dashing = false;
			canHit = true
		}
	}
	else {
		dash_cooldown_timer = max(dash_cooldown_timer - 1, 0);
	}
	#endregion
	
	//Movement
	#region
	if(!playerAttacking and !is_dashing){
		if(_move_x != 0 or _move_y != 0){
			isWalking = true
			//Sprint
			if sprinting and global.PlayerStamina > 0.1{
				audio_stop_sound(snd_Player_Walk)
				if not audio_is_playing(snd_Player_Sprint){
					audio_play_sound(snd_Player_Sprint,4, true)
				}
				global.PlayerSprinting = true
				move_spd *= 1.5	
				global.PlayerStamina = max(global.PlayerStamina - 0.2, 0)
				
			}
				
			move_dir = point_direction(0,0,_move_x, _move_y)
		
			var len = point_distance(0, 0, _move_x, _move_y)
			x_spd = (_move_x / len) * move_spd
			y_spd = (_move_y / len) * move_spd
		
			//Moving Animations
			#region
			if (_move_y < 0) {
				sprite_index = spr_Walk_North_Player
				next_sprite = spr_Idle_North_Player
			} else if (_move_y > 0) {
				sprite_index = spr_Walk_South_Player
				next_sprite = spr_Idle_South_Player
			} else if (_move_x < 0) {
				sprite_index = spr_Walk_West_Player
				next_sprite = spr_Idle_West_Player
			} else if (_move_x > 0) {
				sprite_index = spr_Walk_East_Player
				next_sprite = spr_Idle_East_Player
			}
			#endregion
		}

		else{
			x_spd = 0
			y_spd = 0
			audio_stop_sound(snd_Player_Walk)
			sprite_index = next_sprite
		}
	}
	#endregion
	
	// snap logical position to pixel grid
	x_precise += x_spd
	y_precise += y_spd

	var _new_x = floor(x_precise)
	var _new_y = floor(y_precise)
	
	
	//Collision
	#region
	// Horizontal collision
	if (place_meeting(_new_x, y, obj_Wall)) {
		// snap up against the wall instead of just canceling
		while (!place_meeting(x + sign(x_spd), y, obj_Wall)) {
			x += sign(x_spd)
		}
		x_precise = x
	} 
	else {
		x = _new_x
	}

	// Vertical collision
	if (place_meeting(x, _new_y, obj_Wall)) {
		while (!place_meeting(x, y + sign(y_spd), obj_Wall)) {
			y += sign(y_spd)
		}
		y_precise = y
	} 
	else {
		y = _new_y
	}
	#endregion
	

}
