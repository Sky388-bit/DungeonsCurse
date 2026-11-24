if canInteract and canOpen{
	if !spriteChanged{
		sprite_index = spr_boss_door_unlocked
		spriteChanged = !spriteChanged
	}
	if spriteChanged{
		audio_play_sound(snd_Door_Open,2, false)
		sprite_index = spr_boss_door_openning
	}
}
else if canInteract and not canOpen{
	startDialogue("Boss Door Locked")
}