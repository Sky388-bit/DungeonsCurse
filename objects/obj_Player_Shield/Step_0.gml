if instance_exists(obj_Player){
	x_precise = obj_Player.x
	y_precise = obj_Player.y
	
	if obj_Player.shielding{
		ds_list_add(obj_Player_Camera.depth_list, id)
		global.PlayerMana = clamp(global.PlayerMana -0.1, 0, 100)
	}
}