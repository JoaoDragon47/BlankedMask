draw_self()

if (gem_inserted) {
	if (gem_pulse_side) {
		y_offset_gem += offset_strenght
		if (y_offset_gem >= max_y_offset) {
			gem_pulse_side = !gem_pulse_side
		}
	} else {
		y_offset_gem -= offset_strenght
		if (y_offset_gem <= -max_y_offset) {
			gem_pulse_side = !gem_pulse_side
		}
	}
	var _x_gem = x - (global.tile_size div 2)
	var _y_gem = y_offset_gem + y - (3.5 * global.tile_size)
	switch (gem_id) {
		case GEM_RECTANGLE:
			draw_sprite(spr_gem_rectangle, 0, _x_gem, _y_gem)
			break;
		
		case GEM_LOSANGLE:
			draw_sprite(spr_gem_losangle, 0, _x_gem, _y_gem)
			break;
		
		case GEM_TRIANGLE:
			draw_sprite(spr_gem_triangle, 0, _x_gem, _y_gem)
			break;
		
		case GEM_CIRCLE:
			draw_sprite(spr_gem_circle, 0, _x_gem, _y_gem)
			break;
	}
}