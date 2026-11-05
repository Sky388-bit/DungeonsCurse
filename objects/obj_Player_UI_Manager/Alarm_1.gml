if instance_exists(obj_Player_UI_Manager) and instance_exists(obj_Player){
	if global.PlayerMana < 100 and not obj_Player.shielding and not obj_Player.playerDead{
		global.PlayerMana = clamp(global.PlayerMana +5*food_mult, 0, 100) 
	}
}
alarm[1] = game_get_speed(gamespeed_fps) * mana_tick