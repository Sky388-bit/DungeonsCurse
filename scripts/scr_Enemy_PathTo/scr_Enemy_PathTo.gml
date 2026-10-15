function scr_Enemy_PathTo(_tx, _ty){
	// clear line to the target: walk straight
	if (!collision_line(x, y, _tx, _ty, obj_Wall, false, true)) {
		has_path = false
		scr_Enemy_Movement(_tx, _ty)
		return
	}

	// otherwise (re)build the path on a timer
	if (!has_path or repath_timer <= 0) {
		repath_timer = 20
		has_path = mp_grid_path(global.mp_grid, my_path, x, y, _tx, _ty, true)
		path_step = 1
	}

	if (has_path) {
		var _count = path_get_number(my_path)

		// advance past waypoints we've reached
		while (path_step < _count and point_distance(x_precise, y_precise, path_get_point_x(my_path, path_step), path_get_point_y(my_path, path_step)) <= move_spd) {
			path_step++
		}

		if (path_step < _count) {
			scr_Enemy_Movement(path_get_point_x(my_path, path_step), path_get_point_y(my_path, path_step))
			return
		}
	}

	// no path found: fall back to moving directly
	scr_Enemy_Movement(_tx, _ty)
}