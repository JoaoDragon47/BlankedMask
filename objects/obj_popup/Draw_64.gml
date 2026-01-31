if (global.pause) {exit}
timer--
if (timer <= 0 and alarm[0] <= 0) {
	alarm[0] = 1
}

draw_set_font(fnt_player_ui)
draw_align(fa_middle, fa_center)

draw_text(display_get_gui_width() div 2, 32, message_up)
draw_set_font(fnt_player_ui_small)
draw_text(display_get_gui_width() div 2, 64, message_down)

draw_align()
draw_set_font(-1)