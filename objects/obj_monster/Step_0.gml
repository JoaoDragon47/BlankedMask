if (global.pause) {exit}

run_state()

if (global.mask_mode == MODE_MASK_ON) {
	if (instance_exists(obj_player)) {
		if (abs(current_x - obj_player.current_x) <= 1 and abs(current_y - obj_player.current_y) <= 1) {
			if (!touch_player) {
				touch_player = true
				
				with(obj_player) {
					dir_spr = 3
					
					if (path != noone) {
						path_end()
						path = noone
						path_started = false
					}
					
					change_state(state_null)
				}
				
				if (path == noone) {
					path = path_add()
					
					if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, obj_player.x, obj_player.y, false)) {
						path_start(path, walk_spd, path_action_stop, true)
					}
				}
			}
		}
	}
}

//image_index = global.mask_mode