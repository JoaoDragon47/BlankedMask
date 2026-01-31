function Item() constructor {
	name = ""
	description = ""
	quantity = 1
	
	sprite = noone
}


#region ITEMS PADRÕES

function Wood() : Item() constructor {
	name = "Wood"
	description = "A piece of wood."
	
	sprite = spr_item_wood
}

function Stone() : Item() constructor {
	name = "Stone"
	description = "A hard piece of stone."
	
	sprite = spr_item_stone
}

function Leaf() : Item() constructor {
	name = "Leaf"
	description = "So light..."
	
	sprite = spr_item_leaf
}

function Berries() : Item() constructor {
	name = "Berries"
	description = "Eat to gain '+10 Sanity'."
	
	sprite = spr_item_berries
}

#endregion


#region GEMS

function Gem() : Item() constructor {
	gem_id = 0
}

function RectangleGem() : Gem() constructor {
	name = "Rectangle Gem"
	description = "A magical Rectangle Gem. Maybe you put this on a pedestal."
	
	sprite = spr_gem_rectangle
	gem_id = GEM_RECTANGLE
}

function LosangleGem() : Gem() constructor {
	name = "Losangle Gem"
	description = "A magical Losangle Gem. Maybe you put this on a pedestal."
	
	sprite = spr_gem_losangle
	gem_id = GEM_LOSANGLE
}

function TriangleGem() : Gem() constructor {
	name = "Triangle Gem"
	description = "A magical Triangle Gem. Maybe you put this on a pedestal."
	
	sprite = spr_gem_triangle
	
	gem_id = GEM_TRIANGLE
}

function CircleGem() : Gem() constructor {
	name = "Circle Gem"
	description = "A magical Circle Gem. Maybe you put this on a pedestal."
	
	sprite = spr_gem_circle
	gem_id = GEM_CIRCLE
}

#endregion