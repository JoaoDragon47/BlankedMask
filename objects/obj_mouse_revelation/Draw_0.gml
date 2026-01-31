if (global.pause) {exit}

var yy = -floor(revelation_range / 2); repeat(revelation_range) {
	var xx = -floor(revelation_range / 2); repeat(revelation_range) {
		var _x_tile = current_x + xx
		var _y_tile = current_y + yy
		
		if (ds_grid_get_cell(ds_grid_revelation, _x_tile, _y_tile) != 0) {
			var _tile = ds_grid_get_cell(global.ds_grid_terrain, _x_tile, _y_tile)
			var _colour_tile = COLOUR_DEFAULT
			var _size = 4
			
			switch (_tile) {
				case RESOURCES_ID.SMALL_TREE:
				case RESOURCES_ID.BIG_TREE:
				case RESOURCES_ID.STONE:
				case RESOURCES_ID.SMALL_BUSH:
				case RESOURCES_ID.BIG_BUSH:
				case RESOURCES_ID.BERRIES_BUSH:
					_colour_tile = COLOUR_RESOURCE
					break;
				
				case RESOURCES_ID.PLAYER:
				case RESOURCES_ID.FACE_MONSTER:
				case RESOURCES_ID.PEDESTAL:
				case RESOURCES_ID.GEM:
					_colour_tile = COLOUR_ENTITY
					break;
			}
			
			draw_rectangle_general((_x_tile * global.tile_size) + (global.tile_size div 2) - (_size div 2), (_y_tile * global.tile_size) + (global.tile_size div 2) - (_size div 2), _size, _size, 0, _colour_tile)
			
			if (_x_tile == current_x and _y_tile == current_y) {
				draw_sprite(spr_mouse_selection, 0, _x_tile * global.tile_size, _y_tile * global.tile_size)
			}
		}
		
		xx++
	}
	yy++
}