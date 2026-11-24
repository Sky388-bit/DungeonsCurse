if canPickUp{
	audio_play_sound(snd_Key_Pick_Up,2, false)
	global.fire_key_picked_up = true
	instance_destroy()
}