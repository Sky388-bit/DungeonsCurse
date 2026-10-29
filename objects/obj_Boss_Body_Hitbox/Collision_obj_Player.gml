if instance_exists(obj_Player) and instance_exists(boss_object){
	
	var _boss = boss_object

	if obj_Player.playerAttacking and floor(obj_Player.image_index) == 2
	and _boss.state != "hurt" and _boss.state != "death" and _boss.hit_cooldown_timer <= 0 {
		current_hits++
		// cancel whatever attack was in progress
		if current_hits <= 4{
			_boss.hit_cooldown_timer = _boss.hit_cooldown
			_boss.health_points -= obj_Player.damage
			_boss.is_attacking = false
			_boss.is_comboing = false
			_boss.mask_index = -1 
			_boss.image_index = 0
			_boss.image_speed = 1
			if (_boss.health_points > 0) {
				_boss.state = "hurt"
				_boss.is_hurt = true
			}
			else {
				_boss.state = "death"
				_boss.is_dying = true
			}
			
		}
		else{
			if not armor_alarm{
				armor_alarm = true
				_boss.armor_active = true
				alarm[0] = game_get_speed(gamespeed_fps) * armor_time
			}
			_boss.hit_cooldown_timer = _boss.hit_cooldown
			damage = obj_Player.damage - armor_value
			_boss.health_points -= damage	
			if not _boss.health_points > 0{
				_boss.state = "death"
				_boss.is_dying = true
			}
		}
	}
}