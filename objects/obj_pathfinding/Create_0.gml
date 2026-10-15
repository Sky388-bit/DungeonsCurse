global.grid_cell = 16   // match your tile size
global.mp_grid = mp_grid_create(0, 0, ceil(room_width / global.grid_cell), ceil(room_height / global.grid_cell), global.grid_cell, global.grid_cell)
mp_grid_add_instances(global.mp_grid, obj_Wall, false)