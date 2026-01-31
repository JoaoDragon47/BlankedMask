draw_align(fa_middle, fa_center)
draw_set_font(fnt_player_ui_big)

if (offset_side) {
	y_offset += offset_strenght
	if (y_offset >= offset_max) {
		offset_side = !offset_side
	}
	angle += 0.02
} else {
	y_offset -= offset_strenght
	if (y_offset <= -offset_max) {
		offset_side = !offset_side
	}
	angle -= 0.02
}

draw_text_transformed(display_get_gui_width() div 2, 128 + (y_offset * 0.75), "BLANKED", 2, 2, angle)
draw_text(display_get_gui_width() div 2, (display_get_gui_height() div 2) + y_offset, "PRESS 'ENTER' TO START")
draw_set_font(fnt_player_ui)
draw_text(display_get_gui_width() div 2, (display_get_gui_height() div 2) + y_offset + 32, "PRESS 'ESC' TO LEAVE")

if (fading) {
	alpha += 0.05
	if (alpha >= 1) {
		if (alarm[0] <= 0) {
			alarm[0] = game_get_speed(gamespeed_fps) * 1.5
		}
	}
	
	draw_rectangle_general(-1, -1, display_get_gui_width() + 1, display_get_gui_height() + 1, 0, c_black, alpha)
}

draw_align()
draw_set_font(-1)