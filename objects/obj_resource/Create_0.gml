event_inherited()

resource_id = RESOURCES_ID.SMALL_TREE

loot = {
	item: new Wood(),
	quantity: [1, 4]
}

collect = function() {
	var _fate = {state: "destroy", new_id: RESOURCES_ID.NOTHING}
	switch (resource_id) {
		case RESOURCES_ID.BERRIES_BUSH:
		case RESOURCES_ID.BIG_BUSH:
			_fate = {state: "change", new_id: RESOURCES_ID.SMALL_BUSH}
			break;
	}
	
	return {
		item: loot.item,
		quantity: irandom_range(loot.quantity[0], loot.quantity[1]),
		fate: _fate
	}
}