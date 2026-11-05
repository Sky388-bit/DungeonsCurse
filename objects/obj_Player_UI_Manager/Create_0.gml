global.PlayerStamina = 100
global.PlayerMana = 100
global.PlayerHealth = 100
global.PlayerHunger = 100
global.PlayerSprinting = false

map_shown = false
food_sprite = 0
cam_width = 480
cam_height = 270
food_mult = 1
food_tick = 10
mana_tick = 1
health_tick = 3
stamina_tick = 0.3
alarm[0] = game_get_speed(gamespeed_fps) * food_tick

alarm[1] = game_get_speed(gamespeed_fps) * mana_tick

alarm[2] = game_get_speed(gamespeed_fps) * health_tick

stam_regen_cooldown = 60
stam_regen_cooldown_timer= 0