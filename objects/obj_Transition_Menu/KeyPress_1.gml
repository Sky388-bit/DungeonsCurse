if current_slide == 1 {
    room_goto_next()
}
else if can_advance {
	current_slide++
    can_advance = false
    fade_state = 1
}