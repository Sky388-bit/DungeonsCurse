if opening and current_open_anim_frame < open_anim_length{
	current_open_anim_frame = clamp(current_open_anim_frame+1, 0,7)
	alarm[0] = game_get_speed(gamespeed_fps) / 8
}
else if current_open_anim_frame == 7{
	displayed = true
	opening = false
	global.InventoryOpen = true
	current_open_anim_frame = 0
}