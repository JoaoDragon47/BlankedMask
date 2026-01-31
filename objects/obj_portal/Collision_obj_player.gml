if (other.actived) {
	with (other) {
		actived = false
		
		if (path != noone) {
			path_end()
		}
	}
	
	instance_create_layer(0, 0, "ins_ui", obj_game_win)
}