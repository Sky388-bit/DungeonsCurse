function scr_Play(){
	if room == Main_Menu_2{
		room_goto(Lore_explainer_3)
	}
	else if room == Main_Map_7{
		unpause()
		with obj_Pause_Menu{
			instance_destroy()
		}	
		instance_destroy()
	}
}