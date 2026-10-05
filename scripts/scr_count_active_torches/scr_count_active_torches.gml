function scr_count_active_torches(){
	var _active_torches = 0
	var _num_torches = 0
	with obj_puzzletorch_parent{
		_num_torches++
		if active{
			_active_torches++	
		}
	}
	
	if _active_torches == _num_torches{
		return true	
	}
	else{
		return false	
	}
}