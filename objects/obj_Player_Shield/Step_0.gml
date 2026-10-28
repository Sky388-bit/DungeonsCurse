if instance_exists(obj_Player){
	if obj_Player.shielding{
		global.PlayerMana = clamp(global.PlayerMana -0.2, 0, 100)
	}

}