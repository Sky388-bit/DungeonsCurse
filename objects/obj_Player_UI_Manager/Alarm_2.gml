if instance_exists(obj_Player){
	if global.PlayerHealth < 100 and global.PlayerHunger > 15 and not obj_Player.end_game_button{
		global.PlayerHealth += 1 * food_mult
	}
	else if global.PlayerHunger < 15{
			global.PlayerHealth += 0
	}

}
alarm[2] = game_get_speed(gamespeed_fps) * health_tick