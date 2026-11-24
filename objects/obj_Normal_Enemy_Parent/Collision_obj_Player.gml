if instance_exists(obj_Player){
	if state == "attacking" and obj_Player.shielding and obj_Player.can_hit_shield{
		obj_Player.shield_hit_timer = obj_Player.shield_hit_cooldown
		audio_play_sound(snd_shield_hit,4,false)
		if sprite_index == attack1_anim{
			global.PlayerMana = clamp(global.PlayerMana - attack1_damage, 0, 100)
			if global.PlayerMana < 1{
				obj_Player.shielding = false
			}
		}
		else if sprite_index == attack2_anim{
			global.PlayerMana = clamp(global.PlayerMana - attack2_damage, 0, 100)
			if global.PlayerMana < 1{
				obj_Player.shielding = false
			}
		}
	}
	else if state == "attacking" and global.can_hit_player and not obj_Player.playerAttacking{
		if global.PlayerHealth > 0{
			obj_Player.isHit = true
			if sprite_index == attack1_anim{
				global.PlayerHealth = clamp(global.PlayerHealth - attack1_damage, 0, 100)
			}
			else if sprite_index == attack2_anim{
				global.PlayerHealth = clamp(global.PlayerHealth - attack2_damage, 0, 100)
			}
			global.player_hit_cooldown = global.player_hit
		}
	}
	
	
	if obj_Player.playerAttacking and obj_Player.image_index == 2 and state != "hurt" and state != "death" and hit_cooldown_timer <= 0 {
		audio_play_sound_at(attackSnd,x,y,0,32,64,1,false,6,1,0,1.1)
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
}