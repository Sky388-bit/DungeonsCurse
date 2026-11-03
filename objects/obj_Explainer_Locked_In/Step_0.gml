if checking {
	if not instance_exists(obj_Textbox){
		checking = false
		alarm[1] = game_get_speed(gamespeed_fps) * 0.5
	}
}