function scr_Player_Controller(move_spd){
	//Movement (Animations Inside)
	#region
	var _key_right = keyboard_check(ord("D"))
	var _key_left = keyboard_check(ord("A"))
	var _key_up = keyboard_check(ord("W"))
	var _key_down = keyboard_check(ord("S"))
	
	var _move_x = _key_right - _key_left
	var _move_y = _key_down - _key_up
	
	if(_move_x != 0 or _move_y != 0){
		if sprinting {
			move_spd *= 1.5	
		}
		move_dir = point_direction(0,0,_move_x, _move_y)
		
		var len = point_distance(0, 0, _move_x, _move_y);
		x_spd = (_move_x / len) * move_spd;
		y_spd = (_move_y / len) * move_spd;
		
		//Moving Animations
		#region
		if (_move_y < 0) {
			sprite_index = spr_Walk_North_Player;
		} else if (_move_y > 0) {
			sprite_index = spr_Walk_South_Player;
		} else if (_move_x < 0) {
			sprite_index = spr_Walk_West_Player;
		} else if (_move_x > 0) {
			sprite_index = spr_Walk_East_Player;
		}
		#endregion
	}

	else{
		x_spd = 0
		y_spd = 0
		
		sprite_index = spr_Idle_South_Player
	}
	
	//Collision Block (not yet implemented)
	
	
    // move using precise coords
    x_precise += x_spd;
    y_precise += y_spd;

    // snap logical position to pixel grid

    x = floor(x_precise);
    y = floor(y_precise);
	#endregion
}
