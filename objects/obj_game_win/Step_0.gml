if (alpha < 1) {
	alpha += 0.05
} else {
	if (keyboard_check_pressed(ord("R"))) {
		reset_global_variables()
		game_restart()
	}
}