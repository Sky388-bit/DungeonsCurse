m_x = device_mouse_x_to_gui(0)
m_y = device_mouse_y_to_gui(0)

if place_meeting(m_x, m_y, id) and mouse_check_button_pressed(mb_left){
	button_script()
}