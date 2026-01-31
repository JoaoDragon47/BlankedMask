if (global.pause) {exit}

current_x = mouse_x div global.tile_size
current_y = mouse_y div global.tile_size

//if (global.mask_mode == MODE_MASK_OFF) {
//	if (mouse_check_button_pressed(mb_right)) {
//		ds_grid_set_region(ds_grid_revelation,
//			current_x - floor(revelation_range / 2),
//			current_y - floor(revelation_range / 2),
//			current_x + floor(revelation_range / 2),
//			current_y + floor(revelation_range / 2), 1)
		
//		var _wave_revelation = instance_create_layer((current_x - floor(revelation_range / 2)) * global.tile_size, (current_y - floor(revelation_range / 2)) * global.tile_size, "ins_variables", obj_wave_revelation)
//		_wave_revelation.wave_range = revelation_range
//		_wave_revelation.image_xscale = revelation_range / 3
//		_wave_revelation.image_yscale = revelation_range / 3
//	}
//}