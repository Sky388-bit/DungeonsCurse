if menu_shown{
	gui_x = display_get_gui_width()/2
	gui_y = display_get_gui_height()/2
	draw_set_colour(c_green)
	draw_set_font(FontForBossTitle)
	draw_text(gui_x-80, gui_y -60, "YOU WIN.")
}