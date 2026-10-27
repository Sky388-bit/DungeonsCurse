ds_list_add(obj_Player_Camera.depth_list, id);

scr_Player_Controller(move_spd)

if global.PlayerStamina <= 0 {
	sprinting = false
	global.PlayerSprinting = false	
}

if is_dashing and dash_timer >3 and dash_timer <12{
	global.can_hit_player = false
}
else if global.player_hit_cooldown > 0{
	global.player_hit_cooldown = clamp(global.player_hit_cooldown -1, 0,60)
	global.can_hit_player = false
}
else{
	global.can_hit_player = true
} 

if not global.PlayerSprinting{
	global.PlayerStamina = clamp(global.PlayerStamina + 0.1, 0, 100)
}


if global.PlayerHealth == 0{
	game_end()	
}