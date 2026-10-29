if instance_exists(obj_Player){
	if state == "attacking" and obj_Player.shielding{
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
			if sprite_index == attack1_anim{
				if attack1_damage >= obj_Player.armor_value{
					obj_Player.isHit = true	
				}
				global.PlayerHealth = clamp(global.PlayerHealth - attack1_damage, 0, 100)
			}
			else if sprite_index == attack2_anim{
				if attack2_damage >= obj_Player.armor_value{
					obj_Player.isHit = true	
				}
				global.PlayerHealth = clamp(global.PlayerHealth - attack2_damage, 0, 100)
			}
			else if sprite_index == attack3_anim{
				if attack2_damage >= obj_Player.armor_value{
					obj_Player.isHit = true	
				}
				global.PlayerHealth = clamp(global.PlayerHealth - attack3_damage, 0, 100)
			}
		 
			global.player_hit_cooldown = global.player_hit
		}
	}

}