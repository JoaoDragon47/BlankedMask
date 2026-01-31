if (!global.pause) {
	if (sprite_frame + (sprite_speed / game_get_speed(gamespeed_fps)) < sprite_lenght) {
		sprite_frame += sprite_speed / game_get_speed(gamespeed_fps)
	} else {
		sprite_frame = 0
	}
}

var _x_offset = sprite_size div 2
var _y_offset = (sprite_size div 2) + (sprite_get_width(sprite_index) div 2) - 8

if (sprite_base != noone) {
	draw_sprite_part_ext(sprite_base, sprite_mode, sprite_size * floor(sprite_frame), 0, sprite_size, sprite_size, x - _x_offset, y - _y_offset, sprite_x_scale, sprite_y_scale, sprite_colour, sprite_alpha)
}

//draw_sprite_ext(sprite_index, image_index, x_previous_checked, y_previous_checked, image_xscale, image_yscale, image_angle, image_blend, sprite_alpha)