if (global.pause) {
	draw_rectangle_general(-1 , -1, display_get_gui_width() + 1, display_get_gui_height() + 1, 0, c_black)
	
	draw_set_font(fnt_player_ui_big)
	draw_align(fa_middle, fa_center)
	
	draw_text(display_get_gui_width() div 2, 96, "GAME PAUSED")
	draw_set_font(fnt_player_ui)
	draw_text(display_get_gui_width() div 2, display_get_gui_height() div 2, "PRESS 'ESC' TO RETURN THE GAME.")
	draw_set_font(fnt_player_ui_small)
	draw_align(fa_bottom, fa_center)
	draw_text(display_get_gui_width() div 2, display_get_gui_height() - 96, "IF YOU WANNA CLOSE THE GAME, PRESS AND HOLD 'ESC' FOR 3 SECONDS.")
	
	draw_set_font(-1)
	draw_align()
}