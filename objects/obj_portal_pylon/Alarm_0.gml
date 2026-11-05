var _connect_id = link_id
if instance_exists(obj_Enemy_Portal){
	with obj_portal_parent{
		if _connect_id == portal_link_id{
			other.portal_x = x
			other.portal_y = y
		}
	}
}