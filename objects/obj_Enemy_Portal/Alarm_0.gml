choice = irandom(3)
audio_play_sound_at(snd_portal_spawn,x,y,0,100,300,1,false,2)
switch choice{
	case 0:
		instance_create_layer(x, y +10, "Enemies", obj_bat)
		break
	
	case 1:
		instance_create_layer(x, y +10, "Enemies", obj_demon)
		break
	
	case 2:
		instance_create_layer(x, y +10, "Enemies", obj_ghostfire)
		break
	
	case 3:
		instance_create_layer(x, y +10, "Enemies", obj_slime)
		break
}
total_spawns++
if total_spawns < 10 and canSpawn{
	alarm[0] = game_get_speed(gamespeed_fps) * 20
}