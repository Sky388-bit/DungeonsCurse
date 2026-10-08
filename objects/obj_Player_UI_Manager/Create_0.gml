global.PlayerStamina = 100
global.PlayerMana = 50
global.PlayerHealth = 50
global.PlayerHunger = 50
global.PlayerSprinting = false
cam_width = 480
cam_height = 270

food_tick = 10
mana_tick = 1
health_tick = 3
stamina_tick = 0.3
alarm[0] = game_get_speed(gamespeed_fps) * food_tick

alarm[1] = game_get_speed(gamespeed_fps) * mana_tick

alarm[2] = game_get_speed(gamespeed_fps) * health_tick

alarm[3] = game_get_speed(gamespeed_fps) * stamina_tick