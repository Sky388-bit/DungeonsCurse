if point_distance(x,y, spawn_point_x, spawn_point_y) < 15{
	state = "idle"
}
else{
	alarm[2] = game_get_speed(gamespeed_fps) *0.5
}