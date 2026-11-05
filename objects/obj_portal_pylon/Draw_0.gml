draw_self()
draw_set_colour(c_orange)
if portal_x != noone and portal_y != noone and not portal_destroyed{
	draw_line(x,y, portal_x, portal_y)
}
draw_set_colour(c_black)