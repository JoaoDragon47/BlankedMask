event_inherited()


image_alpha = 1
walk_spd = 0.3
x_dest = x
y_dest = y
path = noone
x_previous_checked = x
y_previous_checked = y


touch_player = false


// Timers
cooldown_to_check_for_player = game_get_speed(gamespeed_fps) * 1
timer_to_check_for_player = 0
cooldown_to_reveal_position = game_get_speed(gamespeed_fps) * 2.5
timer_to_reveal_position = cooldown_to_reveal_position
timer_arm_idle = game_get_speed(gamespeed_fps) * 1.5
timer_to_walk_free = 0


hide = function() {
	image_alpha = 0
}


animation_end = function() {
	return sprite_frame + (sprite_speed / game_get_speed(gamespeed_fps)) >= sprite_lenght
}


check_for_player = function() {
	if (global.mask_mode == MODE_MASK_ON) {
		if (collision_rectangle(x - (12 * global.tile_size), y - (12 * global.tile_size), x + (12 * global.tile_size), y + (12 * global.tile_size), obj_player, false, true)) {
			timer_to_check_for_player--
			if (timer_to_check_for_player <= 0) {
				timer_to_check_for_player = cooldown_to_check_for_player
				if (instance_exists(obj_player)) {
					x_dest = obj_player.x
					y_dest = obj_player.y
					path = path_add()
				
					if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, x_dest, y_dest, false)) {
						path_start(path, walk_spd, path_action_stop, true)
					} else {
						path = noone
					}
				}
			}
		}
	} else {
		if (!touch_player) {
			//if (path != noone) {
			//	path_end()
			//}
			
			timer_to_walk_free--
			if (timer_to_walk_free <= 0) {
				timer_to_walk_free = game_get_speed(gamespeed_fps) * random_range(1.5, 3)
				var _x_random = current_x + irandom_range(-8, 8)
				var _y_random = current_y + irandom_range(-8, 8)
				
				_x_random = clamp(_x_random, 0, global.ds_grid_width - 1)
				_y_random = clamp(_y_random, 0, global.ds_grid_height - 1)
				
				path = path_add()
				
				x_dest = _x_random * global.tile_size + (global.tile_size div 2)
				y_dest = _y_random * global.tile_size + (global.tile_size div 2)
				
				if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, x_dest, y_dest, false)) {
					path_start(path, walk_spd, path_action_stop, true)
					path_started = true
				} else {
					path = noone
					path_started = false
				}
			}
		} else {
			touch_player = false
			if (state != state_free) {
				change_state(state_free)
			}
			
			with (obj_player) {
				if (state == state_null) {
					change_state(state_idle)
				}
			}
			
			if (path != noone) {
				path_end()
			}
		}
	}
}


check_reveal_monster = function() {
	if (sprite_alpha > 0) {
		sprite_alpha -= 0.05
	}
	
	if (global.mask_mode == MODE_MASK_ON) {
		timer_to_reveal_position--
		if (timer_to_reveal_position <= 0)  {
			sprite_alpha = 1
			timer_to_reveal_position = cooldown_to_reveal_position
			
			x_previous_checked = x
			y_previous_checked = y
		}
	}
}


state_free = new State()
state_free.start = function() {
	sprite_frame = 0
	sprite_lenght = 1
	sprite_speed = 0
	sprite_mode = MONSTER_IDLE
}
state_free.step = function() {
	if (path != noone) {
		if (x div global.tile_size != current_x or y div global.tile_size != current_y) {
			global.ds_grid_terrain[# current_x, current_y] = RESOURCES_ID.NOTHING
		
			current_x = x div global.tile_size
			current_y = y div global.tile_size
		
			global.ds_grid_terrain[# current_x, current_y] = RESOURCES_ID.FACE_MONSTER
		}
	}
	
	check_for_player()
	
	check_reveal_monster()
}


state_arm_spawn = new State()
state_arm_spawn.start = function() {
	global.mask_mode = MODE_MASK_OFF
	
	sprite_alpha = 1
	sprite_frame = 0
	sprite_lenght = 5
	sprite_speed = 6
	sprite_mode = MONSTER_ARM_SPAWN
}
state_arm_spawn.step = function() {
	if (animation_end()) {
		change_state(state_arm_idle)
	}
}


state_arm_idle = new State()
state_arm_idle.start = function() {
	sprite_frame = 0
	sprite_lenght = 4
	sprite_speed = 5
	sprite_mode = MONSTER_ARM_IDLE
}
state_arm_idle.step = function() {
	if (timer_arm_idle > 0) {
		timer_arm_idle--
		if (timer_arm_idle <= 0) {
			change_state(state_kill_player)
		}
	}
}


state_kill_player = new State()
state_kill_player.start = function() {
	sprite_frame = 0
	sprite_lenght = 6
	sprite_speed = 5
	sprite_mode = MONSTER_KILL_PLAYER
}
state_kill_player.step = function() {
	if (floor(sprite_frame) == 1) {
		if (obj_player.state != obj_player.state_dead) {
			global.type_of_death = TYPE_DEATH_MONSTER
			
			with (obj_player) {
				sprite_mode = SPRITE_MONSTER_DEATH
				change_state(state_dead)
			}
		}
	}
	
	if (animation_end()) {
		change_state(state_arm_idle)
	}
}


init_state(state_free)


sprite_base = spr_monster_actions
sprite_frame = 0
sprite_lenght = 1
sprite_speed = 0
sprite_x_scale = 1
sprite_y_scale = 1
sprite_alpha = 1
sprite_colour = c_white
sprite_size = 112
sprite_state = 0
sprite_mode = 0