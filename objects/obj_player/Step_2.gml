if (global.pause) {exit}

if (!actived or dead) {exit}

if (sanity_actual <= 0) {
	if (path != noone) {
		path_end()
		path = noone
	}
	
	global.type_of_death = TYPE_DEATH_SANITY
	sprite_mode = SPRITE_SANITY_DEATH
	change_state(state_dead)
}