if canOpen{
	audio_play_sound(snd_Door_Open,2, false)
	sprite_index = spr_door_open
	mask_index = spr_door_open_mask
}
else if point_distance(x,y,obj_Player.x, obj_Player.y) < 48{
	choice = irandom(2)
	if choice == 0{
		startDialogue("Door Locked1")
	}
	else if choice == 1{
		startDialogue("Door Locked2")
	}
	else if choice == 2{
		startDialogue("Door Locked3")
	}
}