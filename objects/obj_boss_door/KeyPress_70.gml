if playerAtDoor and canOpen{
	if !spriteChanged{
		sprite_index = spr_boss_door_unlocked
		spriteChanged = !spriteChanged
	}
	if spriteChanged{
		sprite_index = spr_boss_door_openning
	}
}
else if playerAtDoor and not canOpen{
	startDialogue("Boss Door Locked")
}