function scr_Return_To_Main(){
	application_surface_draw_enable(true)
	surface_resize(application_surface, 320, 180)
	global.paused = false
	room_goto(Main_Menu)
}