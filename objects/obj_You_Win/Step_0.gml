if instance_exists(obj_Final_Boss){
	if obj_Final_Boss.dead{
		if not menu_shown{
			if room != Post_Boss_9{
				room_goto(Post_Boss_9)
			}
		}
	}
}