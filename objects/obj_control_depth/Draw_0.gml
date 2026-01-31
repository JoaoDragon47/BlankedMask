var _grid = global.ds_grid_depth
var _ins_number = instance_number(obj_par_depth)

ds_grid_resize(_grid, 2, _ins_number)

var i = 0; repeat(_ins_number) {
	var _ins = instance_find(obj_par_depth, i)
	with (_ins) {
		_grid[# 0, i] = id
		_grid[# 1, i] = y
		i++
	}
}

ds_grid_sort(_grid, 1, true)

for (var j = 0; j < ds_grid_height(_grid); j++) {
	var _ins_depth = _grid[# 0, j]
	with (_ins_depth) {
		event_perform(ev_draw, 0)
	}
}