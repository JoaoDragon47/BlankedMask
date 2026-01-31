draw_set_alpha(alpha)


draw_rectangle_general(-1, -1, display_get_gui_width() + 1, display_get_gui_height() + 1, 0, c_black, 1)

draw_set_font(fnt_player_ui_big)
draw_align(fa_bottom, fa_center)
draw_text(display_get_gui_width() div 2, display_get_gui_height() div 2, "YOU WIN")
draw_set_font(fnt_player_ui)
draw_text(display_get_gui_width() div 2, (VIEW_SCALE * 16) + (display_get_gui_height() div 2), "PRESS 'R' TO RESTART")

draw_text(display_get_gui_width() div 2, (display_get_gui_height() div 2) - (VIEW_SCALE * 48), "YOU MAKE YOUR OWN WAY TO GET OUT OF THIS WORLD.")
draw_text(display_get_gui_width() div 2, (display_get_gui_height() div 2) - (VIEW_SCALE * 32), "MAYBE YOU WILL BE FINE...")


draw_align()
draw_set_font(-1)
draw_set_alpha(1)