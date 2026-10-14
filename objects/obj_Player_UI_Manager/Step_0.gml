if global.PlayerHunger > 60{
	food_sprite = 0	
}
else if global.PlayerHunger < 60 and global.PlayerHunger >= 40{
	food_sprite = 1	
}
else if global.PlayerHunger < 40 and global.PlayerHunger >= 20{
	food_sprite = 2
}
else{
		food_sprite = 3
}


if not global.PlayerSprinting {
	global.PlayerStamina = clamp(global.PlayerStamina + 0.1, 0, 100)
}
