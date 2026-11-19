if room == Final_Boss_Arena_8{
	audio_stop_sound(snd_background_music)
	if not final_boss{
		audio_play_sound(snd_Boss_Music,1,true)
		final_boss = true
	}
}