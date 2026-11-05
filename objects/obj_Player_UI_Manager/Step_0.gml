if global.PlayerHunger > 60{
	food_sprite = 0	
}
else if global.PlayerHunger < 60 and global.PlayerHunger >= 40{
	food_sprite = 1	
}
else if global.PlayerHunger < 40 and global.PlayerHunger >= 20{
	food_sprite = 2
}
else if global.PlayerHunger < 20{
	food_sprite = 3
}

if global.PlayerSprinting{
	food_tick = 5
}
else{
	food_tick = 10	
}

