cam_width = 320
cam_height = 180

surface_resize(application_surface, cam_width+1, cam_height+1)
application_surface_draw_enable(false)

xTo = x
yTo = y

depth_list = ds_list_create()

