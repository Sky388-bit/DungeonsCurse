function scr_Enemy_SetAttackMask(){
	switch sprite_index{
		case attack1_anim: mask_index = attack1_hitbox; break
		case attack2_anim: mask_index = attack2_hitbox; break
		case attack3_anim: mask_index = attack3_hitbox; break
		default: mask_index = noone
	}
}