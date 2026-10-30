if instance_exists(obj_Player){
	if global.PlayerHunger > 0{
		global.PlayerHunger = global.PlayerHunger - 4;
	}
	else{
		if global.PlayerHealth > 3{
			global.PlayerHealth = floor(global.PlayerHealth - 3)	
		}
		else{
			global.PlayerHealth = 1	
		}
	}
}
alarm[0] = game_get_speed(gamespeed_fps) * food_tick