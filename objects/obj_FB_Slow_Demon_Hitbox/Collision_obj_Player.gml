if instance_exists(obj_Player) and instance_exists(obj_Field_Boss_Slow_Demon){
	if obj_Player.playerAttacking and obj_Player.image_index == 2 and obj_Field_Boss_Slow_Demon.state != "hurt"
	and obj_Field_Boss_Slow_Demon.state != "death" and obj_Field_Boss_Slow_Demon.hit_cooldown_timer <= 0 {
		obj_Field_Boss_Slow_Demon.hit_cooldown_timer = obj_Field_Boss_Slow_Demon.hit_cooldown
		obj_Field_Boss_Slow_Demon.health_points -= obj_Player.damage
		obj_Field_Boss_Slow_Demon.is_attacking = false
		image_index = 0
		image_speed = 1

		if (obj_Field_Boss_Slow_Demon.health_points > 0) {
			obj_Field_Boss_Slow_Demon.state = "hurt"
		}
		else {
			obj_Field_Boss_Slow_Demon.state = "death"
		}
	}
}