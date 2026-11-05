if not opening or closing or global.paused{
	if not global.textOpen{
		if displayed{
			closing = true
			displayed = false
			global.InventoryOpen = false
			alarm[1] = game_get_speed(gamespeed_fps) / 8
		}
		else if not displayed{
			opening = true	
			alarm[0] = game_get_speed(gamespeed_fps) / 8
		}
	}
}