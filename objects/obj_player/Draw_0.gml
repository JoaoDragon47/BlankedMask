if (!global.pause) {
	if (sprite_frame + (sprite_speed / game_get_speed(gamespeed_fps)) < sprite_lenght) {
		sprite_frame += sprite_speed / game_get_speed(gamespeed_fps)
	} else {
		sprite_frame = 0
	}
}

var _x_offset = global.tile_size div 2
var _y_offset = global.tile_size div 2

if (sprite_base != noone) {
	draw_sprite_part_ext(sprite_base, sprite_mode, (sprite_size * (sprite_state * sprite_lenght)) + (sprite_size * floor(sprite_frame)), dir_spr * sprite_size, sprite_size, sprite_size, x - _x_offset, y - _y_offset, sprite_x_scale, sprite_y_scale, sprite_colour, sprite_alpha)
}

if (!actived) {exit}

//if (path != noone) {
//	draw_path(path, previous_x, previous_y, true)
//}


//if (instance_exists(obj_gem)) {
//	var _ins = instance_nearest(x, y, obj_gem)
//	draw_line(x, y, _ins.x, _ins.y)
//}

if (timer_to_get_resource > 1) {
	var _buffer_timer = 1
	var _width_timer_get_resource = global.tile_size + (_buffer_timer * 2)
	var _height_timer_get_resource = 2 + (_buffer_timer * 2)
	var _timer_percentage = timer_to_get_resource / cooldown_to_get_resource
	_timer_percentage = clamp(_timer_percentage, 0, 1)
	
	draw_rectangle_general(x - (global.tile_size div 2) - (2 * _buffer_timer), (current_y * global.tile_size) - (global.tile_size div 2) - (2 * _buffer_timer), _width_timer_get_resource + (2 * _buffer_timer), _height_timer_get_resource + (2 * _buffer_timer))
	draw_rectangle_general(x - (global.tile_size div 2) - _buffer_timer, (current_y * global.tile_size) - (global.tile_size div 2) - _buffer_timer, _width_timer_get_resource * _timer_percentage, _height_timer_get_resource, 0, c_green)
}

if (timer_to_put_gem > 1) {
	var _buffer_timer = 1
	var _width_timer_get_resource = global.tile_size + (_buffer_timer * 2)
	var _height_timer_get_resource = 2 + (_buffer_timer * 2)
	var _timer_percentage = timer_to_put_gem / cooldown_to_put_gem
	_timer_percentage = clamp(_timer_percentage, 0, 1)
	
	draw_rectangle_general(x - (global.tile_size div 2) - (2 * _buffer_timer), (current_y * global.tile_size) - (global.tile_size div 2) - (2 * _buffer_timer), _width_timer_get_resource + (2 * _buffer_timer), _height_timer_get_resource + (2 * _buffer_timer))
	draw_rectangle_general(x - (global.tile_size div 2) - _buffer_timer, (current_y * global.tile_size) - (global.tile_size div 2) - _buffer_timer, _width_timer_get_resource * _timer_percentage, _height_timer_get_resource, 0, c_green)
}