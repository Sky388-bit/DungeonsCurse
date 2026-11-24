if not map_shown{
	audio_play_sound(snd_letter_open,2, false,1,0,1.1)
	map_shown = true	
}
else{
	audio_play_sound(snd_letter_closed,2, false,1,0,1.1)
	map_shown = false	
}