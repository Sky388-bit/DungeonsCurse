function scr_Play(){
	if room == Main_Menu{
		room_goto(Menu_to_Map_transition)
	}
	else if room == Main_Map{
		unpause()
		with obj_Pause_Menu{
			instance_destroy()
		}	
		instance_destroy()
	}
}