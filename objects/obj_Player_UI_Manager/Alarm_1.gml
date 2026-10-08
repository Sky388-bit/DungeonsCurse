if global.PlayerMana < 100{
	global.PlayerMana += 2
}
else{
	global.PlayerMana = 100	
}
alarm[1] = game_get_speed(gamespeed_fps) * mana_tick