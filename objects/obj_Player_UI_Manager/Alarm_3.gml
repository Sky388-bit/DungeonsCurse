if !global.PlayerSprinting{
	global.PlayerStamina = clamp(global.PlayerStamina + 1,0, 100)	
}
alarm[3] = game_get_speed(gamespeed_fps) * stamina_tick
