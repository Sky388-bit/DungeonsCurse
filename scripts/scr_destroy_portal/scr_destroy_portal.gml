function scr_destroy_portal(link_id){
	with obj_portal_parent{
		if link_id == portal_link_id{
			instance_destroy()
			return true
		}
	}
	return false
}