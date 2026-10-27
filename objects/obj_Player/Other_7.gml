if (playerAttacking) {
    playerAttacking = false
    canHit = true
    sprite_index = next_sprite
}

if hurt_anim {
	hurt_anim = false
	sprite_index = next_sprite
	exit
}