if instance_exists(obj_Final_Boss){
	if obj_Final_Boss.dead{
		if not menu_shown{
			menu_shown = true
			gui_w = display_get_gui_width()/2
			gui_h = display_get_gui_height()/2
			instance_create_layer(gui_w +48, gui_h+20, "Buttons", obj_Button_Exit_Map)
			instance_create_layer(gui_w -48, gui_h+20, "Buttons", obj_Button_Menu_Map)	
		}
	}
}