x_spd = 0
y_spd = 0
x_precise = x;
y_precise = y;

sprinting = false

var lay = layer_get_id("Walls")

collision_tilemap = layer_tilemap_get_id(lay)

bbox_half_h = ((bbox_bottom - bbox_top) /2)
bbox_half_w = ((bbox_right - bbox_left) /2)