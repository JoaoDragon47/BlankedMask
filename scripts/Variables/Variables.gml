// Terreno
global.tile_size = 16

// Enum dos IDs dos tiles
enum RESOURCES_ID {
	NOTHING,
	SMALL_TREE,
	BIG_TREE,
	STONE,
	SMALL_BUSH,
	BIG_BUSH,
	BERRIES_BUSH,
	LENGTH,
	GEM,
	PEDESTAL,
	PLAYER,
	FACE_MONSTER
}

// Modo de máscara, tipo da morte do jogador, e gemas inseridas nos pedestais.
global.mask_mode = MODE_MASK_OFF
global.type_of_death = TYPE_DEATH_SANITY
global.gems_inserted = 0


global.pause = false


function reset_global_variables() {
	global.gems_inserted = 0
	global.mask_mode = MODE_MASK_OFF
	global.pause = false
}