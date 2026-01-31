instance_activate_object(obj_resource)

mp_grid = mp_grid_create(0, 0, global.ds_grid_width, global.ds_grid_height, global.tile_size, global.tile_size)
mp_grid_add_instances(mp_grid, obj_resource, true)

var i = 0; repeat(instance_number(obj_pedestal)) {
	var _pedestal = instance_find(obj_pedestal, i)
	mp_grid_add_cell(mp_grid, _pedestal.current_x, _pedestal.current_y)
	
	i++
}

instance_deactivate_object(obj_resource)
instance_activate_object(obj_gem)