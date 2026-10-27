if instance_exists(obj_Player){
	if state == "attacking" and global.can_hit_player and !obj_Player.playerAttacking{
		if image_index > 2{
			obj_Player.isHit = true
			if sprite_index == attack1_anim{
				global.PlayerHealth = clamp(global.PlayerHealth - attack1_damage, 0, 100)
			}
			else if sprite_index == attack2_anim{
				global.PlayerHealth = clamp(global.PlayerHealth - attack2_damage, 0, 100)
			}
			else if sprite_index == attack3_anim{
				global.PlayerHealth = clamp(global.PlayerHealth - attack3_damage, 0, 100)
			}
		 
			global.player_hit_cooldown = global.player_hit
		}
	}
	/*
	if obj_Player.playerAttacking and obj_Player.image_index == 2 and state != "hurt" and state != "death" and hit_cooldown_timer <= 0 {
		hit_cooldown_timer = hit_cooldown
		health_points -= obj_Player.damage
		is_attacking = false
		image_index = 0
		image_speed = 1

		if (health_points > 0) {
			state = "hurt"
		}
		else {
			state = "death"
		}
	}
	*/

}