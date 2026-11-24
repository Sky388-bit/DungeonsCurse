if instance_exists(obj_Player){
	if state == "attacking" and obj_Player.shielding and obj_Player.can_hit_shield{
		audio_play_sound(snd_shield_hit,4,false)
		obj_Player.shield_hit_timer = obj_Player.shield_hit_cooldown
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
		else if sprite_index == attack3_anim{
			global.PlayerMana = clamp(global.PlayerMana - attack3_damage, 0, 100)
			if global.PlayerMana < 1{
				obj_Player.shielding = false
			}
		}
	}
	else if state == "attacking" and global.can_hit_player{
		if image_index > 2{
			if global.PlayerHealth > 0{
				if sprite_index == attack1_anim{
					if obj_Player.playerAttacking{
						if attack1_damage >= obj_Player.armor_value{
							obj_Player.isHit = true	
						}
					}
					else{
						obj_Player.isHit = true	
					}
					global.PlayerHealth = clamp(global.PlayerHealth - attack1_damage, 0, 100)
				}
				else if sprite_index == attack2_anim{
					if obj_Player.playerAttacking{
						if attack2_damage >= obj_Player.armor_value{
							obj_Player.isHit = true	
						}
					}
					else{
						obj_Player.isHit = true	
					}

					global.PlayerHealth = clamp(global.PlayerHealth - attack2_damage, 0, 100)
				}
				else if sprite_index == attack3_anim{
					if obj_Player.playerAttacking{
						if attack3_damage >= obj_Player.armor_value{
							obj_Player.isHit = true	
						}
					}
					else{
						obj_Player.isHit = true	
					}
					global.PlayerHealth = clamp(global.PlayerHealth - attack3_damage, 0, 100)
				}
		 
				global.player_hit_cooldown = global.player_hit
			}
		}
	}

}