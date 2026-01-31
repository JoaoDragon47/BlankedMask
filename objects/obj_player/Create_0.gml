event_inherited()

// Movimentação
dir_spr = 3
spd_without_mask = 1.4
spd_with_mask = 0.8
walk_spd = spd_without_mask
spd = walk_spd
x_dest = x
y_dest = y
previous_x = x_dest
previous_y = y_dest
current_x = x div global.tile_size
current_y = y div global.tile_size
resource_target = noone


// Atributos
dead = false
sanity_max = 100
sanity_actual = sanity_max


// Inventário
inventory = new Inventory(5)
inventory_array = inventory.get_inventory()
//inventory.add_item(new RectangleGem())
//inventory.add_item(new TriangleGem())
//inventory.add_item(new LosangleGem())
//inventory.add_item(new CircleGem())
slot_item_selected = 0
slot_item_used = 0


// Câmera do jogador
camera = instance_create_layer(x, y, "ins_entities", obj_camera)


// Mouse do jogador
mouse_object = instance_create_layer(0, 0, "ins_mouse_draw", obj_mouse_revelation)


// Timers
cooldown_to_get_resource = game_get_speed(gamespeed_fps) * 1.5
timer_to_get_resource = 0
cooldown_to_lose_sanity = game_get_speed(gamespeed_fps) * 0.8
timer_to_lose_sanity = cooldown_to_lose_sanity
cooldown_to_restore_sanity = game_get_speed(gamespeed_fps) * 3
timer_to_restore_sanity = cooldown_to_restore_sanity
timer_to_game_over = game_get_speed(gamespeed_fps) * 3
cooldown_to_put_gem = game_get_speed(gamespeed_fps) * 5
timer_to_put_gem = 0
timer_to_footstep = 0
timer_alarm_0 = game_get_speed(gamespeed_fps) * 5


// Colisores.
colliders = [layer_tilemap_get_id("ts_walls")]


// Inputs
key_right = new Input(KEYBOARD_TYPE, "D")
key_left = new Input(KEYBOARD_TYPE, "A")
key_up = new Input(KEYBOARD_TYPE, "W")
key_down = new Input(KEYBOARD_TYPE, "S")
key_mask = new Input(KEYBOARD_TYPE, "E")
key_use_item = new Input(KEYBOARD_TYPE, "Q")


// Movimentação/Estados
animation_end = function() {
	return sprite_frame + (sprite_speed / game_get_speed(gamespeed_fps)) >= sprite_lenght
}


restore_sanity_over_time = function(_timer_in_seconds) {
	if (sanity_actual < sanity_max) {
		timer_to_restore_sanity--
		if (timer_to_restore_sanity <= 0) {
			restore_sanity(1)
			timer_to_restore_sanity = game_get_speed(gamespeed_fps) * _timer_in_seconds
		}
	}
}


restore_sanity = function(_value) {
	sanity_actual += _value
	sanity_actual = clamp(sanity_actual, 0, sanity_max)
}


drain_sanity_over_time = function(_timer_in_seconds) {
	if (sanity_actual > 0) {
		timer_to_lose_sanity--
		if (timer_to_lose_sanity <= 0) {
			drain_sanity(1)
			timer_to_lose_sanity = game_get_speed(gamespeed_fps) * _timer_in_seconds
		}
	}
}


drain_sanity = function(_value) {
	sanity_actual -= _value
	sanity_actual = clamp(sanity_actual, 0, sanity_max)
}


check_sanity = function() {
	if (global.mask_mode == MODE_MASK_ON) {
		show_nearest_tiles()
		drain_sanity_over_time(0.8)
	} else {
		//show_nearest_tiles()
		drain_sanity_over_time(3)
	}
}


move_player_to_tile = function() {
	if (mouse_check_button_pressed(mb_left)) {
		var _x_tile = mouse_object.current_x
		var _y_tile = mouse_object.current_y
		var _tile_id = ds_grid_get_cell(global.ds_grid_terrain, _x_tile, _y_tile)
		
		if ((_x_tile != current_x or _y_tile != current_y) and ds_grid_get_cell(mouse_object.ds_grid_revelation, _x_tile, _y_tile) != 0) {
			switch (_tile_id) {
				case RESOURCES_ID.PEDESTAL:
					var _item_hand = inventory_array[slot_item_selected]
					if (_item_hand != -1) {
						if (!variable_struct_exists(_item_hand, "gem_id")) {
							return
						}
						
						var _temp_resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_pedestal, false, true)
						if (_temp_resource_target == noone or _temp_resource_target.gem_id != _item_hand.gem_id) {
							return
						}
						
						slot_item_used = slot_item_selected
						
						var _paths = array_create(4, noone)
						for (var i = 0; i <= 3; i++) {
							if (i mod 2 == 1) { // Ímpar
								var _y_tile_to_move = _y_tile + (i == 3 ? 1 : -1)
								var _current_tile_id = ds_grid_get_cell(global.ds_grid_terrain, _x_tile, _y_tile + (i == 1 ? -1 : 1))
								if (_current_tile_id == RESOURCES_ID.NOTHING) {
									_paths[i] = {xx: _x_tile, yy: _y_tile_to_move, path: path_add()}
									if (!mp_grid_path(obj_map_grid.mp_grid, _paths[i].path, x, y, (_x_tile * global.tile_size) + (global.tile_size div 2), (_y_tile_to_move * global.tile_size) + (global.tile_size div 2), false)) {
										_paths[i] = noone
									}
								} else if (_current_tile_id == RESOURCES_ID.PLAYER) {
									resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_pedestal, false, true)
									
									if (resource_target != noone) {
										path_end()
										path = noone
										path_started = false
										
										change_state(state_put_gem)
									}
									exit
								}
							} else {
								var _x_tile_to_move = _x_tile + (i == 0 ? 1 : -1)
								var _current_tile_id = ds_grid_get_cell(global.ds_grid_terrain, _x_tile_to_move, _y_tile)
								if (_current_tile_id == RESOURCES_ID.NOTHING) {
									_paths[i] = {xx: _x_tile_to_move, yy: _y_tile, path: path_add()}
									if (!mp_grid_path(obj_map_grid.mp_grid, _paths[i].path, x, y, (_x_tile_to_move * global.tile_size) + (global.tile_size div 2), (_y_tile * global.tile_size) + (global.tile_size div 2), false)) {
										_paths[i] = noone
									}
								} else if (_current_tile_id == RESOURCES_ID.PLAYER) {
									resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_pedestal, false, true)
									
									if (resource_target != noone) {
										path_end()
										path = noone
										path_started = false
										
										change_state(state_put_gem)
									}
									exit
								}
							}
						}
						
						var _path_minimum = _paths[0]
						for (var i = 0; i <= 3; i++) {
							if (_paths[i] != noone) {
								if (_path_minimum == noone) {
									_path_minimum = _paths[i]
								} else {
									var _current_path = _paths[i]
									if (path_get_length(_current_path.path) < path_get_length(_path_minimum.path)) {
										_path_minimum = _current_path
									}
								}
							}
						}
						
						if (_path_minimum != noone) {
							x_dest = (_path_minimum.xx * global.tile_size) + (global.tile_size div 2)
							y_dest = (_path_minimum.yy * global.tile_size) + (global.tile_size div 2)
							path = _path_minimum.path
							
							resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_pedestal, false, true)
							
							if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, x_dest, y_dest, false) and resource_target != noone) {
								path_start(path, walk_spd, path_action_stop, true)
								path_started = true
								
								previous_x = x
								previous_y = y
								
								change_state(state_go_insert_gem)
							} else {
								path = noone
								path_started = false
							}
						}
						
						for (var i = 0; i <= 3; i++) {
							_paths[i] = noone
						}
					}
					break;
				case RESOURCES_ID.GEM:
				//case RESOURCES_ID.SMALL_TREE:
				//case RESOURCES_ID.BIG_TREE:
				//case RESOURCES_ID.STONE:
				//case RESOURCES_ID.SMALL_BUSH:
				//case RESOURCES_ID.BIG_BUSH:
				case RESOURCES_ID.BERRIES_BUSH:
					if (_tile_id == RESOURCES_ID.GEM or global.mask_mode == MODE_MASK_ON) {
						var _paths = array_create(4, noone)
						for (var i = 0; i <= 3; i++) {
							if (i mod 2 == 1) { // Ímpar
								var _y_tile_to_move = _y_tile + (i == 3 ? 1 : -1)
								var _current_tile_id = ds_grid_get_cell(global.ds_grid_terrain, _x_tile, _y_tile + (i == 1 ? -1 : 1))
								if (_current_tile_id == RESOURCES_ID.NOTHING) {
									_paths[i] = {xx: _x_tile, yy: _y_tile_to_move, path: path_add()}
									if (!mp_grid_path(obj_map_grid.mp_grid, _paths[i].path, x, y, (_x_tile * global.tile_size) + (global.tile_size div 2), (_y_tile_to_move * global.tile_size) + (global.tile_size div 2), false)) {
										_paths[i] = noone
									}
								} else if (_current_tile_id == RESOURCES_ID.PLAYER) {
									resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_resource, false, true)
									
									if (resource_target != noone) {
										path_end()
										path = noone
										path_started = false
										
										change_state(state_get_resource)
									}
									exit
								}
							} else {
								var _x_tile_to_move = _x_tile + (i == 0 ? 1 : -1)
								var _current_tile_id = ds_grid_get_cell(global.ds_grid_terrain, _x_tile_to_move, _y_tile)
								if (_current_tile_id == RESOURCES_ID.NOTHING) {
									_paths[i] = {xx: _x_tile_to_move, yy: _y_tile, path: path_add()}
									if (!mp_grid_path(obj_map_grid.mp_grid, _paths[i].path, x, y, (_x_tile_to_move * global.tile_size) + (global.tile_size div 2), (_y_tile * global.tile_size) + (global.tile_size div 2), false)) {
										_paths[i] = noone
									}
								} else if (_current_tile_id == RESOURCES_ID.PLAYER) {
									resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_resource, false, true)
									
									if (resource_target != noone) {
										path_end()
										path = noone
										path_started = false
										
										change_state(state_get_resource)
									}
									exit
								}
							}
						}
						
						var _path_minimum = _paths[0]
						for (var i = 0; i <= 3; i++) {
							if (_paths[i] != noone) {
								if (_path_minimum == noone) {
									_path_minimum = _paths[i]
								} else {
									var _current_path = _paths[i]
									if (path_get_length(_current_path.path) < path_get_length(_path_minimum.path)) {
										_path_minimum = _current_path
									}
								}
							}
						}
						
						if (_path_minimum != noone) {
							x_dest = (_path_minimum.xx * global.tile_size) + (global.tile_size div 2)
							y_dest = (_path_minimum.yy * global.tile_size) + (global.tile_size div 2)
							path = _path_minimum.path
							
							resource_target = collision_rectangle(_x_tile * global.tile_size, _y_tile * global.tile_size, (_x_tile * global.tile_size) + (global.tile_size - 1), (_y_tile * global.tile_size) + (global.tile_size - 1), obj_resource, false, true)
							
							if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, x_dest, y_dest, false) and resource_target != noone) {
								path_start(path, walk_spd, path_action_stop, true)
								path_started = true
								
								previous_x = x
								previous_y = y
								
								change_state(state_go_get_resource)
							} else {
								path = noone
								path_started = false
							}
						}
						
						for (var i = 0; i <= 3; i++) {
							_paths[i] = noone
						}
					}
					break;
				case RESOURCES_ID.NOTHING:
					x_dest = (_x_tile * global.tile_size) + (global.tile_size div 2)
					y_dest = (_y_tile * global.tile_size) + (global.tile_size div 2)
					path = path_add()
					
					if (mp_grid_path(obj_map_grid.mp_grid, path, x, y, x_dest, y_dest, false)) {
						path_start(path, walk_spd, path_action_stop, true)
						path_started = true
						
						previous_x = x
						previous_y = y
						
						change_state(state_walk)
					} else {
						path = noone
						path_started = false
					}
					break;
			}
		}
	}
}


show_nearest_tiles = function() {
	var _x_range_revelation = (current_x - floor(mouse_object.revelation_range / 2)) * global.tile_size
	var _y_range_revelation = (current_y - floor(mouse_object.revelation_range / 2)) * global.tile_size
	
	//if (!instance_exists(obj_monster)) {
	//	instance_activate_object(obj_monster)
	//}
	//for (var i = 0; i < instance_number(obj_monster); i++) {
	//	var _ins_monster = instance_find(obj_monster, i)
	//	_ins_monster.show()
	//}
	instance_activate_region(_x_range_revelation, _y_range_revelation, mouse_object.revelation_range * global.tile_size, mouse_object.revelation_range * global.tile_size, true)
	var _ds_list_resources = ds_list_create()
	if (collision_rectangle_list(_x_range_revelation, _y_range_revelation, _x_range_revelation + (mouse_object.revelation_range * global.tile_size) - 1, _y_range_revelation + (mouse_object.revelation_range * global.tile_size) - 1, obj_resource, true, true, _ds_list_resources, false)) {
		var _resources_in_way = ds_list_size(_ds_list_resources)
		for (var i = 0; i < _resources_in_way; i++) {
			var _resource = _ds_list_resources[| i]
			_resource.show()
		}
	}
	ds_list_destroy(_ds_list_resources)
	
	with (mouse_object) {
		ds_grid_set_region(ds_grid_revelation,
			other.current_x - floor(revelation_range / 2),
			other.current_y - floor(revelation_range / 2),
			other.current_x + floor(revelation_range / 2),
			other.current_y + floor(revelation_range / 2), 1)
	}
}


update_x_and_y_tile = function() {
	if ((x div global.tile_size != current_x) or (y div global.tile_size != current_y)) {
		if (ds_grid_get_cell(global.ds_grid_terrain, current_x, current_y) == RESOURCES_ID.PLAYER) {
			global.ds_grid_terrain[# current_x, current_y] = RESOURCES_ID.NOTHING
		}
		
		current_x = x div global.tile_size
		current_y = y div global.tile_size
		
		if (ds_grid_get_cell(global.ds_grid_terrain, current_x, current_y) == RESOURCES_ID.NOTHING) {
			global.ds_grid_terrain[# current_x, current_y] = RESOURCES_ID.PLAYER
		}
	}
	
	footstep_sounds()
}


eat_berries = function() {
	if (sanity_actual < sanity_max) {
		var _item_slot_selected = inventory_array[slot_item_selected]
		if (_item_slot_selected != -1) {
			if (_item_slot_selected.sprite == spr_item_berries) {
				if (key_use_item.press_key()) {
					inventory.remove_item(inventory_array[slot_item_selected], 1)
					sanity_actual += 10
					
					sanity_actual = clamp(sanity_actual, 0, sanity_max)
					if (!audio_is_playing(snd_eat_berries_1) and !audio_is_playing(snd_eat_berries_2)) {
						audio_play_sound(choose(snd_eat_berries_1, snd_eat_berries_2), AUDIO_PRIORITY_EFFECTS, false, 0.65)
					}
				}
			}
		}
	}
}


footstep_sounds = function() {
	timer_to_footstep--
	if (timer_to_footstep <= 0) {
		timer_to_footstep = game_get_speed(gamespeed_fps) * (global.mask_mode == MODE_MASK_OFF ? 0.35 : 0.6)
		var _pitch = random_range(0.85, 1.15)
		audio_play_sound(snd_player_footstep, AUDIO_PRIORITY_EFFECTS, false, 0.4, 0, _pitch)
	}
}


state_idle = new State()
state_idle.start = function() {
	sprite_state = IDLE
}
state_idle.step = function() {
	check_sanity()
	
	if (key_mask.press_key()) {
		if (sprite_mode == SPRITE_BASE) {
			change_state(state_put_mask_on)
		} else {
			change_state(state_put_mask_off)
		}
		return
	}
	
	eat_berries()
	
	move_player_to_tile()
}


state_walk = new State()
state_walk.start = function() {
	sprite_state = WALK
}
state_walk.step = function() {
	check_sanity()
	
	dir = point_direction(previous_x, previous_y, x, y)
	dir_spr = (dir + 45) div 90
	dir_spr = clamp(dir_spr, 0, 3)
	
	previous_x = x
	previous_y = y
	
	update_x_and_y_tile()
	
	eat_berries()
	
	move_player_to_tile()
}


state_go_get_resource = new State()
state_go_get_resource.step = function() {
	check_sanity()
	
	dir = point_direction(previous_x, previous_y, x, y)
	dir_spr = (dir + 45) div 90
	dir_spr = clamp(dir_spr, 0, 3)
	
	previous_x = x
	previous_y = y
	
	update_x_and_y_tile()
	
	eat_berries()
	
	move_player_to_tile()
}


state_get_resource = new State()
state_get_resource.start = function() {
	dir = point_direction(x, y, resource_target.x + (global.tile_size div 2), resource_target.y + (global.tile_size div 2))
	dir_spr = dir div 90
	dir_spr = clamp(dir_spr, 0, 3)
	
	sprite_state = CATCHING
	if (global.mask_mode == MODE_MASK_ON) {
		cooldown_to_get_resource = game_get_speed(gamespeed_fps) * 2.5
	} else {
		cooldown_to_get_resource = game_get_speed(gamespeed_fps) * 1.5
	}
	timer_to_get_resource = cooldown_to_get_resource
	audio_play_sound(snd_searching_item, AUDIO_PRIORITY_EFFECTS, false, 0.5, 0, random_range(0.9, 1.1))
}
state_get_resource.step = function() {
	check_sanity()
	
	timer_to_get_resource--
	if (timer_to_get_resource < 0) {
		var _result_resource = resource_target.collect()
		if (inventory.add_item(_result_resource.item, _result_resource.quantity)) {
			switch (_result_resource.fate.state) {
				case "destroy":
					global.ds_grid_terrain[# resource_target.current_x, resource_target.current_y] = RESOURCES_ID.NOTHING
					mp_grid_clear_cell(obj_map_grid.mp_grid, resource_target.current_x, resource_target.current_y)
					instance_destroy(resource_target)
					break;
				
				case "change":
					global.ds_grid_terrain[# resource_target.current_x, resource_target.current_y] = _result_resource.fate.new_id
					var _new_resource = create_resource(_result_resource.fate.new_id, resource_target.current_x, resource_target.current_y)
					instance_destroy(resource_target)
					break;
			}
		}
		
		change_state(state_idle)
	}
}
state_get_resource.stop = function() {
	timer_to_get_resource = 0
	resource_target = noone
}


state_go_insert_gem = new State()
state_go_insert_gem.step = function() {
	check_sanity()
	
	dir = point_direction(previous_x, previous_y, x, y)
	dir_spr = (dir + 45) div 90
	dir_spr = clamp(dir_spr, 0, 3)
	
	previous_x = x
	previous_y = y
	
	update_x_and_y_tile()
	
	eat_berries()
	
	move_player_to_tile()
}


state_put_gem = new State()
state_put_gem.start = function() {
	dir = point_direction(x, y, resource_target.x + (global.tile_size div 2), resource_target.y + (global.tile_size div 2))
	dir_spr = dir div 90
	dir_spr = clamp(dir_spr, 0, 3)
	
	sprite_state = CATCHING
	timer_to_put_gem = cooldown_to_put_gem
}
state_put_gem.step = function() {
	check_sanity()
	
	timer_to_put_gem--
	if (timer_to_put_gem < 0) {
		global.gems_inserted++
		resource_target.gem_inserted = true
		inventory.remove_item(inventory_array[slot_item_used], 1)
		
		if (global.gems_inserted >= 4) {
			instance_create_layer((global.ds_grid_width div 2) * global.tile_size, (global.ds_grid_height div 2) * global.tile_size, "ins_pedestal", obj_portal)
		}
		
		change_state(state_idle)
	}
}
state_put_gem.stop = function() {
	timer_to_put_gem = 0
	resource_target = noone
	
	audio_play_sound(snd_gem_placed, AUDIO_PRIORITY_EFFECTS, false, 0.5, 0, random_range(0.9, 1.15))
}


state_put_mask_on = new State()
state_put_mask_on.start = function() {
	walk_spd = spd_with_mask
	
	dir_spr = 3
	sprite_frame = 0
	sprite_lenght = 6
	sprite_speed = 4
	sprite_mode = SPRITE_PUTTING_MASK_ON
	
	audio_play_sound(snd_put_mask_on, AUDIO_PRIORITY_EFFECTS, false, 0.4, 0, random_range(0.9, 1.15))
}
state_put_mask_on.step = function() {
	check_sanity()
	
	if (animation_end()) {
		change_state(state_idle)
		return
	}
}
state_put_mask_on.stop = function() {
	sprite_frame = 0
	sprite_lenght = 2
	sprite_speed = 3
	sprite_mode = SPRITE_MASK_ON
	global.mask_mode = MODE_MASK_ON
	
	if (!instance_exists(obj_monster)) {
		instance_activate_object(obj_monster)
	}
	
	for (var i = 0; i < instance_number(obj_monster); i++) {
		var _ins_monster = instance_find(obj_monster, i)
		_ins_monster.x_previous_checked = _ins_monster.x
		_ins_monster.y_previous_checked = _ins_monster.y
	}
	
	camera.zoom = true
	layer_enable_fx("ef_vignette", true)
}


state_put_mask_off = new State()
state_put_mask_off.start = function() {
	walk_spd = spd_without_mask
	
	dir_spr = 3
	sprite_frame = 0
	sprite_lenght = 6
	sprite_speed = 4
	sprite_mode = SPRITE_PUTTING_MASK_OFF
	
	audio_play_sound(snd_put_mask_off, AUDIO_PRIORITY_EFFECTS, false, 0.4, 0, random_range(0.9, 1.15))
}
state_put_mask_off.step = function() {
	check_sanity()
	
	if (animation_end()) {
		change_state(state_idle)
		return
	}
}
state_put_mask_off.stop = function() {
	sprite_frame = 0
	sprite_lenght = 2
	sprite_speed = 3
	sprite_mode = SPRITE_BASE
	global.mask_mode = MODE_MASK_OFF
	
	camera.zoom = false
	layer_enable_fx("ef_vignette", false)
}


state_dead = new State()
state_dead.start = function() {
	global.mask_mode = MODE_MASK_OFF
	dead = true
	sprite_frame = 0
	sprite_state = IDLE
	switch (sprite_mode) {
		case SPRITE_SANITY_DEATH:
			sprite_lenght = 7
			sprite_speed = 4
			
			audio_play_sound(snd_sanity_kill_player, AUDIO_PRIORITY_EFFECTS, false, 0.5, 0, random_range(0.9, 1.1))
			break;
		
		case SPRITE_MONSTER_DEATH:
			sprite_lenght = 5
			sprite_speed = 3
			
			audio_play_sound(snd_monster_kill_player_1, AUDIO_PRIORITY_EFFECTS, false, 1, 0, random_range(0.9, 1.1))
			audio_play_sound(snd_monster_kill_player_2, AUDIO_PRIORITY_EFFECTS + 1, false, 0.15, 0, random_range(0.9, 1.1))
			break;
	}
}
state_dead.step = function() {
	if (animation_end()) {
		sprite_frame = sprite_lenght - 1
		sprite_speed = 0
	}
	
	timer_to_game_over--
	if (timer_to_game_over <= 0) {
		change_state(state_game_over)
	}
}


state_game_over = new State()
state_game_over.start = function() {
	actived = false
	instance_create_layer(0, 0, "ins_ui", obj_game_over)
}


state_null = new State()


init_state(state_idle)


path = noone
path_started = false

sprite_mode = SPRITE_BASE
sprite_state = IDLE
sprite_size = 16
sprite_base = spr_player
sprite_frame = 0
sprite_lenght = 2
sprite_speed = 3
sprite_angle = 0
sprite_colour = c_white
sprite_alpha = 1
sprite_x_scale = 1
sprite_y_scale = 1


message_id = 0
alarm[0] = game_get_speed(gamespeed_fps) * 5