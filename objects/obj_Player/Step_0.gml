ds_list_add(obj_Player_Camera.depth_list, id);
if instance_exists(obj_Player_UI_Manager){
	if global.PlayerHealth >0{
		scr_Player_Controller(move_spd)
	}
}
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
	if not end_game_button{
		playerDead = true
		move_spd = 0
		canHit = false
		image_speed = 0
		pause()
		end_game_button = true
		gui_w = display_get_gui_width()/2
		gui_h = display_get_gui_height()/2
	}
}

if shield_hit_timer > 0{
	can_hit_shield = false
	shield_hit_timer = clamp(shield_hit_timer -1, 0, shield_hit_cooldown)	
}
else{
	can_hit_shield = true	
}

if shielding{
	global.can_hit_player = false
}