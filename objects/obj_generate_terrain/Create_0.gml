randomise()

global.ds_grid_width = room_width div global.tile_size
global.ds_grid_height = room_height div global.tile_size
global.ds_grid_terrain = ds_grid_create(global.ds_grid_width, global.ds_grid_height)
ds_grid_clear(global.ds_grid_terrain, 0)


// Spawnar os recursos padrões
var yy = 0; repeat (global.ds_grid_height) {
	var xx = 0; repeat (global.ds_grid_width) {
		if (chance(0.3)) {
			if ((xx >= (global.ds_grid_width div 2) - 4 and xx <= (global.ds_grid_width div 2) + 4) and (yy >= (global.ds_grid_height div 2) - 4 and yy <= (global.ds_grid_height div 2) + 4)) {
				continue
			} else {
				var _tile_id = irandom_range(0, RESOURCES_ID.LENGTH - 1)
				var _resource = create_resource(_tile_id, xx, yy)
				//show_message(_resource)
				instance_deactivate_object(_resource)
			}
		}
		
		xx++
	}
	
	yy++
}


// Spawnar os monstros
monster_quantity = 10
while (monster_quantity > 0) {
	var _xx = irandom(global.ds_grid_width - 1)
	var _yy = irandom(global.ds_grid_height - 1)
	
	if (ds_grid_get_cell(global.ds_grid_terrain, _xx, _yy) == RESOURCES_ID.NOTHING) {
		global.ds_grid_terrain[# _xx, _yy] = RESOURCES_ID.FACE_MONSTER
		var _face_monster = instance_create_layer((_xx * global.tile_size) + (global.tile_size div 2), ((_yy + 1) * global.tile_size) - 1, "ins_entities", obj_monster)
		instance_deactivate_object(_face_monster)
		monster_quantity--
	}
}


// Spawnar o player
var _x_center = (global.ds_grid_width div 2)
var _y_center = (global.ds_grid_height div 2)
global.ds_grid_terrain[# _x_center, _y_center + 2] = RESOURCES_ID.PLAYER
instance_create_layer((_x_center * global.tile_size) + (global.tile_size div 2), ((2 + _y_center) * global.tile_size) + (global.tile_size div 2), "ins_entities", obj_player)


var _x_pedestal_rectangle = _x_center - 3
var _y_pedestal_rectangle = _y_center - 3
global.ds_grid_terrain[# _x_pedestal_rectangle, _y_pedestal_rectangle] = RESOURCES_ID.PEDESTAL
pedestal_rectangle = instance_create_layer((_x_pedestal_rectangle * global.tile_size) + (global.tile_size div 2), (_y_pedestal_rectangle * global.tile_size) + (global.tile_size - 1), "ins_pedestal", obj_pedestal, {
	image_blend: COLOUR_GEM_RECTANGLE
})
pedestal_rectangle.gem_id = GEM_RECTANGLE
pedestal_rectangle.current_x = _x_pedestal_rectangle
pedestal_rectangle.current_y = _y_pedestal_rectangle


var _x_pedestal_losangle = _x_center + 3
var _y_pedestal_losangle = _y_center - 3
global.ds_grid_terrain[# _x_pedestal_losangle, _y_pedestal_losangle] = RESOURCES_ID.PEDESTAL
pedestal_losangle = instance_create_layer((_x_pedestal_losangle * global.tile_size) + (global.tile_size div 2), (_y_pedestal_losangle * global.tile_size) + (global.tile_size - 1), "ins_pedestal", obj_pedestal, {
	image_blend: COLOUR_GEM_LOSANGLE
})
pedestal_losangle.gem_id = GEM_LOSANGLE
pedestal_losangle.current_x = _x_pedestal_losangle
pedestal_losangle.current_y = _y_pedestal_losangle


var _x_pedestal_triangle = _x_center - 3
var _y_pedestal_triangle = _y_center + 4
global.ds_grid_terrain[# _x_pedestal_triangle, _y_pedestal_triangle] = RESOURCES_ID.PEDESTAL
pedestal_triangle = instance_create_layer((_x_pedestal_triangle * global.tile_size) + (global.tile_size div 2), (_y_pedestal_triangle * global.tile_size) + (global.tile_size - 1), "ins_pedestal", obj_pedestal, {
	image_blend: COLOUR_GEM_TRIANGLE
})
pedestal_triangle.gem_id = GEM_TRIANGLE
pedestal_triangle.current_x = _x_pedestal_triangle
pedestal_triangle.current_y = _y_pedestal_triangle


var _x_pedestal_circle = _x_center + 3
var _y_pedestal_circle = _y_center + 4
global.ds_grid_terrain[# _x_pedestal_circle, _y_pedestal_circle] = RESOURCES_ID.PEDESTAL
pedestal_circle = instance_create_layer((_x_pedestal_circle * global.tile_size) + (global.tile_size div 2), (_y_pedestal_circle * global.tile_size) + (global.tile_size - 1), "ins_pedestal", obj_pedestal, {
	image_blend: COLOUR_GEM_CIRCLE
})
pedestal_circle.gem_id = GEM_CIRCLE
pedestal_circle.current_x = _x_pedestal_circle
pedestal_circle.current_y = _y_pedestal_circle


// Spawnar as 4 gemas
var _gems_sprites = [spr_gem_rectangle, spr_gem_losangle, spr_gem_triangle, spr_gem_circle]
for (var i = 0; i < array_length(_gems_sprites); i++)  {
	var _xx_random = irandom(global.ds_grid_width - 1)
	var _yy_random = irandom(global.ds_grid_height - 1)
	
	var _side = irandom(3)
	switch (_side) {
		case 0: // Direita
			_xx_random = irandom_range(round(global.ds_grid_width * 0.75), global.ds_grid_width - 1)
			_yy_random = irandom(global.ds_grid_height - 1)
			break;
		
		case 1: // Cima
			_xx_random = irandom(global.ds_grid_width - 1)
			_yy_random = irandom(round(global.ds_grid_height * 0.25))
			break;
		
		case 2: // Esquerda
			_xx_random = irandom(round(global.ds_grid_width * 0.25))
			_yy_random = irandom(global.ds_grid_height - 1)
			break;
		
		case 3: // Baixo
			_xx_random = irandom(global.ds_grid_width - 1)
			_yy_random = irandom_range(round(global.ds_grid_height * 0.75), global.ds_grid_height - 1)
			break;
		
	}
	
	var _tile_id = ds_grid_get_cell(global.ds_grid_terrain, _xx_random, _yy_random)
	
	switch (_tile_id) {
		case RESOURCES_ID.PLAYER:
			while (_tile_id == RESOURCES_ID.PLAYER) {
				_xx_random = irandom(global.ds_grid_width - 1)
				_yy_random = irandom(global.ds_grid_height - 1)
				
				_tile_id = ds_grid_get_cell(global.ds_grid_terrain, _xx_random, _yy_random)
			}
			break;
		
		default:
			instance_activate_region(_xx_random * global.tile_size, _yy_random * global.tile_size, global.tile_size - 1, global.tile_size - 1, true)
			var _sumable_in_tile = collision_rectangle(_xx_random * global.tile_size, _yy_random * global.tile_size, _xx_random * global.tile_size + (global.tile_size - 1), _yy_random * global.tile_size + (global.tile_size - 1), obj_sumable_tile, false, true)
			if (_sumable_in_tile != noone) {
				instance_destroy(_sumable_in_tile)
			}
			break;
	}
	
	global.ds_grid_terrain[# _xx_random, _yy_random] = RESOURCES_ID.GEM
	var _gem = instance_create_layer(_xx_random * global.tile_size, _yy_random * global.tile_size, "ins_entities", obj_gem, {
		sprite_index: _gems_sprites[i]
	})
	_gem.gem_id = i
	_gem.current_x = _xx_random
	_gem.current_y = _yy_random
}