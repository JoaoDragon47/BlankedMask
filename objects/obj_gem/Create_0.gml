event_inherited()

image_alpha = 1

current_x = 0
current_y = 0

gem_id = 0

collect = function() {
	var _item = new Item()
	switch (gem_id) {
		case GEM_RECTANGLE:
			_item = new RectangleGem()
			break;
		
		case GEM_LOSANGLE:
			_item = new LosangleGem()
			break;
		
		case GEM_TRIANGLE:
			_item = new TriangleGem()
			break;
		
		case GEM_CIRCLE:
			_item = new CircleGem()
			break;
	}
	return {
		item: _item,
		quantity: 1,
		fate: {state: "destroy", new_id: RESOURCES_ID.NOTHING}
	}
}