function Player_Controller(move_spd){
	var _key_right = keyboard_check(ord("D"))
	var _key_left = keyboard_check(ord("A"))
	var _key_up = keyboard_check(ord("W"))
	var _key_down = keyboard_check(ord("S"))
	
	var _move_x = _key_right - _key_left
	var _move_y = _key_down - _key_up
	
	if(_move_x != 0 or _move_y != 0){
		move_dir = point_direction(0,0,_move_x, _move_y)
		
		x_spd = lengthdir_x(move_spd, move_dir)
		y_spd = lengthdir_y(move_spd, move_dir)
	}
	else{
		x_spd = 0
		y_spd = 0
	}
	
	//Collision Block (not yet implemented)
	//Horizontal
	x += x_spd
	
	//Vertical
	y += y_spd
	
	
}