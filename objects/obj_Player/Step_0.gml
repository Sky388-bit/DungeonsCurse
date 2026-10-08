ds_list_add(obj_Player_Camera.depth_list, id);

scr_Player_Controller(move_spd)

if global.PlayerStamina <= 0 {
	sprinting = false
	global.PlayerSprinting = false
}