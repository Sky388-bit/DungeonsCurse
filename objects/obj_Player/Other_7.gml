if (playerAttacking) {
    playerAttacking = false
    canHit = true
    sprite_index = next_sprite
}

else if hurt_anim {
	hurt_anim = false
	sprite_index = next_sprite
	exit
}

else if end_game_button{
	pause()
	playerDead = true
}