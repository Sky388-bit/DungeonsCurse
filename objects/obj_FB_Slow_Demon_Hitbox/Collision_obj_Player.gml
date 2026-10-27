if instance_exists(obj_Player) and instance_exists(obj_Field_Boss_Slow_Demon){
	var _boss = obj_Field_Boss_Slow_Demon

	if obj_Player.playerAttacking and floor(obj_Player.image_index) == 2
	and _boss.state != "hurt" and _boss.state != "death" and _boss.hit_cooldown_timer <= 0 {

		_boss.hit_cooldown_timer = _boss.hit_cooldown
		_boss.health_points -= obj_Player.damage

		// cancel whatever attack was in progress
		_boss.is_attacking = false
		_boss.is_comboing = false
		_boss.mask_index = -1 // back to its own sprite mask; see note below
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
}