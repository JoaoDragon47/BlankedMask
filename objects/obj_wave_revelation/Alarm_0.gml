var _x_initial_to_scan = x + (global.tile_size div 2)
var _y_initial_to_scan = y + (global.tile_size div 2)
var _width_to_scan = (wave_range * global.tile_size) - (global.tile_size div 2)
var _height_to_scan = (wave_range * global.tile_size) - (global.tile_size div 2) - 1
instance_activate_region(_x_initial_to_scan, _y_initial_to_scan, _width_to_scan, _height_to_scan, true)

var _ds_list_objects = ds_list_create()

if (collision_rectangle_list(_x_initial_to_scan, _y_initial_to_scan, _x_initial_to_scan + _width_to_scan, _y_initial_to_scan + _height_to_scan, obj_sumable_tile, true, true, _ds_list_objects, false)) {
	var _objects_count = ds_list_size(_ds_list_objects)
	for (var i = 0; i < _objects_count; i++) {
		var _object = _ds_list_objects[| i]
		_object.show()
	}
}

ds_list_destroy(_ds_list_objects)