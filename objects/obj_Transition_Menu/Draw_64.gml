var gui_w = display_get_gui_width()
var gui_h = display_get_gui_height()

if can_advance {
    draw_set_halign(fa_center)
    draw_set_valign(fa_middle)
    draw_set_colour(c_white)
    draw_text(gui_w/2, (gui_h/4)*3, "Press any key to continue")
    draw_set_halign(fa_left)
    draw_set_valign(fa_top)
}

if fade_alpha > 0 {
    draw_set_alpha(fade_alpha)
    draw_set_colour(c_black)
    draw_rectangle(0, 0, gui_w, gui_h, false)
    draw_set_alpha(1)
}