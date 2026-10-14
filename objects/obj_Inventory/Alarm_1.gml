if closing and current_close_anim_frame < closing_anim_length{
	current_close_anim_frame= clamp(current_close_anim_frame+1,0,7)
	alarm[1]= game_get_speed(gamespeed_fps) / 8
}
else if current_close_anim_frame == 7{
	closing = false
	current_close_anim_frame = 0
}