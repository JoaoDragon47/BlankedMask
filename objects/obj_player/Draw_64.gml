if (global.pause) {exit}

if (!actived) {exit}

draw_set_font(fnt_player_ui)
var _x_sanity_bar = 24 * VIEW_SCALE
var _y_sanity_bar = 24 * VIEW_SCALE
var _width_sanity_bar = 64 * VIEW_SCALE
var _height_sanity_bar = 16 * VIEW_SCALE
var _buffer_sanity_bar = 2 * VIEW_SCALE
var _sanity_percentage = (sanity_actual / sanity_max)
var _sanity_alpha = 1
var _c = c_white

if (current_x <= 6 and current_y <= 5) {
	_x_sanity_bar = display_get_gui_width() - (24 * VIEW_SCALE) - _width_sanity_bar - (2 * _buffer_sanity_bar)
}

if (device_mouse_x_to_gui(0) >= _x_sanity_bar and device_mouse_x_to_gui(0) <= _x_sanity_bar + _width_sanity_bar + (2 * _buffer_sanity_bar)) {
	if (device_mouse_y_to_gui(0) >= _y_sanity_bar and device_mouse_y_to_gui(0) <= _y_sanity_bar + _height_sanity_bar + (2 * _buffer_sanity_bar)) {
		_sanity_alpha = 0.15
	}
}

draw_align(fa_bottom)
draw_text_colour(_x_sanity_bar + (2 * VIEW_SCALE), _y_sanity_bar - (2 * VIEW_SCALE), "SANITY", _c, _c, _c, _c, _sanity_alpha)
draw_rectangle_general(_x_sanity_bar, _y_sanity_bar, _width_sanity_bar + (_buffer_sanity_bar * 2), _height_sanity_bar + (_buffer_sanity_bar * 2), 0, _c, _sanity_alpha)
draw_rectangle_general(_x_sanity_bar + _buffer_sanity_bar, _y_sanity_bar + _buffer_sanity_bar, _width_sanity_bar * _sanity_percentage, _height_sanity_bar, 0, c_black, _sanity_alpha)


var _width_slot = sprite_get_width(spr_inventory_slot) * VIEW_SCALE
var _height_slot = sprite_get_height(spr_inventory_slot) * VIEW_SCALE
var _x_inventory = (display_get_gui_width() / 2) - ((inventory.size / 2) * _width_slot)
var _y_inventory = display_get_gui_height() - _height_slot
var _buffer_inventory = 2 * VIEW_SCALE
var _buffer_slot = 3 * VIEW_SCALE


var _item_slot_selected = inventory_array[slot_item_selected]

for (var i = 0; i < inventory.size; i++) {
	var _x_inventory_slot = _x_inventory + (i * _width_slot) + (i * _buffer_inventory)
	var _y_inventory_slot = _y_inventory
	
	draw_sprite_ext(spr_inventory_slot, 0, _x_inventory_slot, _y_inventory_slot, VIEW_SCALE, VIEW_SCALE, 0, c_white, 1)
	
	var _item = inventory_array[i]
	if (_item != -1) {
		var _x_item_slot = _x_inventory_slot + _buffer_slot
		var _y_item_slot = _y_inventory_slot + _buffer_slot
		
		draw_sprite_ext(_item.sprite, 0, _x_item_slot, _y_item_slot, VIEW_SCALE, VIEW_SCALE, 0, c_white, 1)
		draw_align(fa_bottom, fa_right)
		draw_text(_x_inventory_slot + _width_slot - _buffer_slot, _y_item_slot + _height_slot - _buffer_slot, _item.quantity)
	}
	
	if (i == slot_item_selected) {
		draw_sprite_ext(spr_inventory_slot_selected, 0, _x_inventory_slot, _y_inventory_slot, VIEW_SCALE, VIEW_SCALE, 0, c_white, 1)
	}
}


if (_item_slot_selected != -1) {
	var _w_description_area = 112 * VIEW_SCALE
	var _h_description_area = 128 * VIEW_SCALE
	var _x_description_area = display_get_gui_width() - _w_description_area
	var _y_description_area = (display_get_gui_height() div 2) - (_h_description_area div 2)
	var _border_description = 8 * VIEW_SCALE
	var _description_alpha = 1
	
	if (current_x >= global.ds_grid_width - 8) {
		_x_description_area = 0
	}
	
	if (device_mouse_x_to_gui(0) >= _x_description_area and device_mouse_x_to_gui(0) <= _x_description_area + _w_description_area) {
		if (device_mouse_y_to_gui(0) >= _y_description_area and device_mouse_y_to_gui(0) <= _y_description_area + _h_description_area) {
			_description_alpha = 0.15
		}
	}
	
	// Fundo da descrição
	draw_rectangle_general(_x_description_area, _y_description_area, _w_description_area, _h_description_area, 0, c_white, _description_alpha)
	
	
	// Sprite do item na descrição
	draw_sprite_ext(spr_inventory_slot, 0, _x_description_area + _border_description, _y_description_area + _border_description, VIEW_SCALE * 2, VIEW_SCALE * 2, 0, c_white, _description_alpha)
	draw_sprite_ext(_item_slot_selected.sprite, 0, _x_description_area + (2 * _buffer_slot) + _border_description, _y_description_area + (2 * _buffer_slot) + _border_description, VIEW_SCALE * 2, VIEW_SCALE * 2, 0, c_white, _description_alpha)
	
	
	// Nome do item
	draw_set_colour(c_black)
	draw_align(fa_top)
	draw_set_alpha(_description_alpha)
	draw_text_ext(_x_description_area + (2 * _border_description) + (2 * VIEW_SCALE * sprite_get_width(spr_inventory_slot)), _y_description_area + _border_description, _item_slot_selected.name, font_get_size(fnt_player_ui) * 1.2, _w_description_area - ((3 * _border_description) + (2 * VIEW_SCALE * sprite_get_width(spr_inventory_slot))))
	
	
	// Descrição do item
	draw_text_ext(_x_description_area + _border_description, _y_description_area + (2 * _border_description) + (2 * VIEW_SCALE * sprite_get_height(spr_inventory_slot)), _item_slot_selected.description, font_get_size(fnt_player_ui) * 1.2, _w_description_area - (2 * _border_description))
	
	if (_item_slot_selected.sprite == spr_item_berries) {
		draw_sprite_ext(spr_buttons_icon, 0, _x_inventory - _buffer_inventory - (sprite_get_width(spr_buttons_icon) * VIEW_SCALE), _y_inventory + _buffer_inventory, VIEW_SCALE, VIEW_SCALE, 0, c_white, 1)
		
		draw_align(fa_middle, fa_center)
		draw_set_colour(c_white)
		draw_text(_x_inventory - _buffer_inventory - ((sprite_get_width(spr_buttons_icon) div 2) * VIEW_SCALE), _y_inventory + _buffer_inventory + ((sprite_get_height(spr_buttons_icon) div 2) * VIEW_SCALE), "Q")
	}
	draw_set_alpha(1)
}

draw_set_colour(c_white)
draw_align()
draw_set_font(-1)