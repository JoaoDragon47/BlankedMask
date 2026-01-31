if (global.pause) {
	if (keyboard_check(vk_escape)) {
		timer_holding++
		if (timer_holding >= game_get_speed(gamespeed_fps) * 3) {
			game_end()
		}
	}
}

if (keyboard_check_released(vk_escape)) {
	timer_holding = 0
	global.pause = !global.pause
	
	if (global.pause) {
		with (obj_player) {
			if (path != noone) {
				other.path_player = path_add()
				mp_grid_path(obj_map_grid.mp_grid, other.path_player, x, y, x_dest, y_dest, false)
				
				path_end()
				path = noone
				path_started = false
			}
		}
		
		var i = 0; repeat(instance_number(obj_monster)) {
			var _ins_monster = instance_find(obj_monster, i)
			with (_ins_monster) {
				path_end()
				path = noone
				path_started = false
				
				timer_to_check_for_player = 0
			}
			i++
		}
	} else {
		if (path_player != noone) {
			with (obj_player) {
				path = other.path_player
				
				path_start(path, walk_spd, path_action_stop, true)
			}
			path_player = noone
		}
	}
}