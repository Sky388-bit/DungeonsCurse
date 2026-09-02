ds_list_clear(depth_list);

if instance_exists(obj_Player){
	xTo = obj_Player.x
	yTo = obj_Player.y
}

x += (xTo -x)/25
y += (yTo -y)/25

var cam_x = floor(x-(cam_width*0.5))
var cam_y = floor(y-(cam_height*0.5))
camera_set_view_pos(view_camera[0], cam_x, cam_y)

