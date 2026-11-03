function scr_Enemy_Movement(move_to_x, move_to_y){
	sprite_index = walk_anim
	var _old_mask = mask_index
	
	if body_mask != noone{
		mask_index = body_mask
	}
	
	if (place_meeting(x, y, obj_Wall)) {
		for (var _r = 1; _r <= 8; _r++) {
			if (!place_meeting(x + _r, y, obj_Wall)) { x += _r; break }
			if (!place_meeting(x - _r, y, obj_Wall)) { x -= _r; break }
			if (!place_meeting(x, y + _r, obj_Wall)) { y += _r; break }
			if (!place_meeting(x, y - _r, obj_Wall)) { y -= _r; break }
		}
		x_precise = x
		y_precise = y
	}
	var _dx = move_to_x - x_precise
	var _dy = move_to_y - y_precise
	var _len = point_distance(0, 0, _dx, _dy)

	if (_len > move_spd) {
		x_spd = (_dx / _len) * move_spd
		y_spd = (_dy / _len) * move_spd
	}
	else {
		x_spd = _dx
		y_spd = _dy
	}

	if (_dx > 1){
		image_xscale = 1
	}
	else if (_dx < -1){
		image_xscale = -1
	}

	x_precise += x_spd
	y_precise += y_spd

	var _new_x = round(x_precise)
	var _new_y = round(y_precise)

	// Horizontal collision
	if (x_spd != 0 and place_meeting(_new_x, y, obj_Wall)) {
		while (!place_meeting(x + sign(x_spd), y, obj_Wall)) {
			x += sign(x_spd)
		}
		x_precise = x
	}
	else {
		x = _new_x
	}

	// Vertical collision
	if (y_spd != 0 and place_meeting(x, _new_y, obj_Wall)) {
		while (!place_meeting(x, y + sign(y_spd), obj_Wall)) {
			y += sign(y_spd)
		}
		y_precise = y
	}
	else {
		y = _new_y
	}
	
	mask_index = _old_mask
}