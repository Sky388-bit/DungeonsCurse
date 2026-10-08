if sprinting{
	global.PlayerStamina = clamp(global.PlayerStamina - 1, 0, 100) 
	alarm[1]= game_get_speed(gamespeed_fps) * 0.1
}
