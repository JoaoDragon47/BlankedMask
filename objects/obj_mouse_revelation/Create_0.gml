current_x = mouse_x div global.tile_size
current_y = mouse_y div global.tile_size


revelation_range = 5
ds_grid_revelation = ds_grid_create(global.ds_grid_width, global.ds_grid_height)
ds_grid_clear(ds_grid_revelation, 0)
ds_grid_set_region(ds_grid_revelation, (global.ds_grid_width div 2) - 4, (global.ds_grid_height div 2) - 4, (global.ds_grid_width div 2) + 4, (global.ds_grid_height div 2) + 4, 1)

instance_activate_region(((global.ds_grid_width div 2) - 2) * global.tile_size, ((global.ds_grid_height div 2) - 2) * global.tile_size, 5 * global.tile_size, 4 * global.tile_size, true)