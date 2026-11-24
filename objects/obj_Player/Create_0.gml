x_spd = 0
y_spd = 0
x_precise = x;
y_precise = y;

sprinting = false
shielding = false

//Dash Variables
dash_speed = 3
is_dashing = false
dash_duration = 14
dash_timer = 0
dash_cooldown = 30
dash_cooldown_timer = 0

bbox_half_h = ((bbox_bottom - bbox_top) /2)
bbox_half_w = ((bbox_right - bbox_left) /2)

canHit = true
playerAttacking = false

next_sprite = spr_Idle_South_Player

isHit = false
hurt_anim = false

global.can_hit_player = true
global.player_hit = 45
global.player_hit_cooldown = 0
if instance_exists(obj_Inventory) and room == Final_Boss_Arena_8{
	if global.boots_picked_up{
		move_spd = 1.7	
	}

	if global.orb_picked_up{
		damage = 22	
	}
}
end_game_button = false

shield_hit_timer = 0
shield_hit_cooldown = 40
can_hit_shield = true


normal_move_speed = move_spd

playerDead = false


//sound
audio_falloff_set_model(audio_falloff_linear_distance_clamped)
audio_listener_orientation(0, 0, 1, 0, -1, 0)

isWalking = false