function Inventory(_size) constructor {
	size = _size
	inventory = array_create(size, -1)
	
	
	add_item = function(_item, _quantity = 1) {
		var _index = find_item(_item)
		if (_index != -1) {
			inventory[_index].quantity += _quantity
			return true
		} else {
			if (_quantity <= 0) {return true}
			var _empty_slot = find_empty_slot(_item)
			if (_empty_slot != -1) {
				inventory[_empty_slot] = _item
				inventory[_empty_slot].quantity = _quantity
				return true
			}
		}
		return false
	}
	
	
	remove_item = function(_item, _quantity = 1) {
		var _index = get_item(_item, _quantity)
		if (_index != -1) {
			inventory[_index].quantity -= _quantity
			if (inventory[_index].quantity <= 0) {
				delete_item(_index)
			}
		}
		return false
	}
	
	
	delete_item = function(_index) {
		inventory[_index] = -1
	}
	
	
	get_item = function(_item, _quantity) {
		var _index = find_item(_item)
		if (_index != -1) {
			if (inventory[_index].quantity >= _quantity) {
				return _index
			}
		}
		return -1
	}
	
	
	find_item = function(_item) {
		var i = 0; repeat(size) {
			if (inventory[i] != -1) {
				if (inventory[i].name == _item.name) {
					return i
				}
			}
			
			i++
		}
		return -1
	}
	
	
	find_empty_slot = function(_item) {
		var i = 0; repeat(size) {
			if (inventory[i] == -1) {
				return i
			}
			
			i++
		}
		return -1
	}
	
	
	get_inventory = function() {
		return inventory
	}
}