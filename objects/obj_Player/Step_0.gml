ds_list_add(obj_Player_Camera.depth_list, id);

audio_listener_position(x, y, 0)

if isWalking and not audio_is_playing(snd_Player_Walk) and not global.paused{
	audio_play_sound(snd_Player_Walk,5, true)	
}
if not sprinting and audio_is_playing(snd_Player_Sprint){
	audio_stop_sound(snd_Player_Sprint)
}
//Player controller
if instance_exists(obj_Player_UI_Manager){
	if global.PlayerHealth >0 and not global.paused{
		scr_Player_Controller(move_spd)
	}
}

//Sprint
if global.PlayerStamina <= 0 {
	sprinting = false
	global.PlayerSprinting = false	
}

//Is the player hittable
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


//Dash trail
if is_dashing{
	var _trail_obj = instance_create_layer(x, y, "Walls", obj_Player_Dash_Trail)
	
	with _trail_obj{
		sprite_index = other.sprite_index
		image_index = other.image_index
		image_xscale = other.image_xscale
		image_alpha = 0.6
	}	
}
//Stamina regen
if not global.PlayerSprinting{
	global.PlayerStamina = clamp(global.PlayerStamina + 0.1, 0, 100)
}

//End Game
if global.PlayerHealth == 0{
	if not end_game_button{
		sprite_index = spr_player_death
		move_spd = 0
		canHit = false
		end_game_button = true
	}
}

//shielding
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