gpu_set_blendenable(false)

var _scale = window_get_width()/cam_width

draw_surface_ext(
	application_surface,
	0 - (frac(x) * _scale),
	0 - (frac(y) * _scale),
	_scale,
	_scale,
	0,
	c_white,
	1.0
)

gpu_set_blendenable(true)

ds_list_sort(depth_list, true); // sort ascending — pairs with a script below

var _count = ds_list_size(depth_list);
for (var i = 0; i < _count; i++) {
	var _inst = depth_list[| i];
	if (!instance_exists(_inst)) continue;

	var _px = (_inst.x_precise - x + (cam_width * 0.5)) * _scale;
	var _py = (_inst.y_precise - y + (cam_height * 0.5)) * _scale;

	draw_sprite_ext(_inst.sprite_index, _inst.image_index, _px, _py,
		_inst.image_xscale * _scale, _inst.image_yscale * _scale,
		_inst.image_angle, _inst.image_blend, _inst.image_alpha);
}