draw_set_alpha(0.6)
draw_set_colour(c_black)
draw_rectangle(0, 0, gui_w, gui_h, false)

draw_set_alpha(1)
instance_create_layer(gui_x, gui_y -45, "Buttons", obj_Button_Play_Map)
instance_create_layer(gui_x, gui_y -15, "Buttons", obj_Button_Controls_Map)
instance_create_layer(gui_x, gui_y +15, "Buttons", obj_Button_Menu_Map)
instance_create_layer(gui_x, gui_y +45, "Buttons", obj_Button_Exit_Map)