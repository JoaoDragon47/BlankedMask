draw_set_alpha(alpha)


draw_rectangle_general(-1, -1, display_get_gui_width() + 1, display_get_gui_height() + 1, 0, c_black, 1)

draw_set_font(fnt_player_ui_big)
draw_align(fa_bottom, fa_center)
draw_text(display_get_gui_width() div 2, display_get_gui_height() div 2, "GAME OVER")
draw_set_font(fnt_player_ui)
draw_text(display_get_gui_width() div 2, (VIEW_SCALE * 16) + (display_get_gui_height() div 2), "PRESS 'R' TO RESTART")

var _death_message = "YOUR SANITY WAS DRAINED TO LIMIT..."
switch (global.type_of_death) {
	case TYPE_DEATH_SANITY:
		_death_message = "YOUR SANITY WAS DRAINED TO LIMIT..."
		break;
	
	case TYPE_DEATH_MONSTER:
		_death_message = "YOU DIED TO THE THINK OF THE OTHER WORLD..."
		break;
}

draw_text(display_get_gui_width() div 2, (display_get_gui_height() div 2) - (VIEW_SCALE * 32), _death_message)


draw_align()
draw_set_font(-1)
draw_set_alpha(1)