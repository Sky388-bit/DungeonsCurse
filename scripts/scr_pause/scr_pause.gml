function pause(){
	global.paused = true
	audio_stop_sound(snd_Player_Walk)
	audio_pause_all()
	with obj_Normal_Enemy_Parent{
		move_spd = 0
		image_speed = 0
	}
	with obj_Player{
		move_spd = 0
		image_speed = 0
	}
}

function unpause(){
	global.paused = false
	audio_resume_all()
	with obj_Normal_Enemy_Parent{
		move_spd = normal_move_speed
		image_speed = 1
	}
	
	with obj_Player{
		move_spd = normal_move_speed
		image_speed = 1
	}
}