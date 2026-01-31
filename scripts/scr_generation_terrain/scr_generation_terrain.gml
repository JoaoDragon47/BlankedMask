function create_resource(_id, _xx, _yy) {
	global.ds_grid_terrain[# _xx, _yy] = _id
	var _resource = instance_create_layer(_xx * global.tile_size, _yy * global.tile_size, "ins_resources", obj_resource)
	_resource.current_x = _xx
	_resource.current_y = _yy
	_resource.resource_id = _id
	
	switch (_id) {
		case RESOURCES_ID.SMALL_TREE:
			_resource.sprite_index = spr_small_tree
			_resource.loot = {
				item: new Wood(),
				quantity: [1, 3]
			}
			break;
		case RESOURCES_ID.BIG_TREE:
			_resource.sprite_index = spr_big_tree
			_resource.loot = {
				item: new Wood(),
				quantity: [2, 5]
			}
			break;
					
		case RESOURCES_ID.STONE:
			_resource.sprite_index = spr_stone
			_resource.loot = {
				item: new Stone(),
				quantity: [1, 6]
			}
			break;
					
		case RESOURCES_ID.SMALL_BUSH:
			_resource.sprite_index = spr_small_bush
			_resource.loot = {
				item: new Wood(),
				quantity: [0, 2]
			}
			break;
					
		case RESOURCES_ID.BIG_BUSH:
			_resource.sprite_index = spr_big_bush
			_resource.loot = {
				item: new Leaf(),
				quantity: [4, 9]
			}
			break;
					
		case RESOURCES_ID.BERRIES_BUSH:
			_resource.sprite_index = spr_berries_bush
			_resource.loot = {
				item: new Berries(),
				quantity: [1, 3]
			}
			break;
	}
	
	return _resource
}