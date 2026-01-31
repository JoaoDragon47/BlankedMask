///@description Pega um valor decimal entre 0 e 1, se for menor que o 'Value', retorna 'true', se não, retorna 'false'.
///@param {real} [Value]
///@return {bool}
function chance(_percentage) {
	return random(1) < _percentage
}


function map_value(_value, _current_lower_bound, _current_upper_bound, _desired_lowered_bound, _desired_upper_bound) {
    return (((_value - _current_lower_bound) / (_current_upper_bound - _current_lower_bound)) * (_desired_upper_bound - _desired_lowered_bound)) + _desired_lowered_bound
}


function approach(_first_value, _final_value, _value) {
	if (_first_value > _final_value) {
		return max(_first_value - _value, _final_value)
	} else {
		return min(_first_value + _value, _final_value)
	}
}


///@description Retorna um valor aleatório da array entregue.
///@param {Array} [Array]
///@return {Any}
function array_random(_array) {
	return _array[irandom_range(0, array_length(_array) - 1)]
}


function ds_grid_get_cell(_grid, _x, _y) {
	if ((_x >= 0 and _x < ds_grid_width(_grid)) and (_y >= 0 and _y < ds_grid_height(_grid))) {
		return _grid[# _x, _y]
	}
	return -1
}


function draw_rectangle_general(_x, _y, _width, _height, _angle = 0, _colour = c_white, _alpha = 1) {
	draw_sprite_ext(Pixel, 0, _x, _y, _width - 1, _height - 1, _angle, _colour, _alpha)
}


function draw_align(_valign = fa_top, _halign = fa_left) {
	draw_set_valign(_valign)
	draw_set_halign(_halign)
}