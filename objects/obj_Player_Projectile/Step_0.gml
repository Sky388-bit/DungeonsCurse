x_precise += lengthdir_x(2, direction);
y_precise += lengthdir_y(2, direction);

x = floor(x_precise);
y = floor(y_precise);

ds_list_add(obj_Player_Camera.depth_list, id);