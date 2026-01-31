event_inherited()

current_x = x div global.tile_size
current_y = y div global.tile_size

activated = false
image_alpha = 0
timer_to_deactivate = game_get_speed(gamespeed_fps) * 1.5

show = function() {
	image_alpha = 1
	activated = true
	timer_to_deactivate = game_get_speed(gamespeed_fps) * 1
}


hide = function() {
	image_alpha = 0
	activated = false
	instance_deactivate_object(self)
}


sumable_action = function() {
	if (activated) {
		timer_to_deactivate--
		if (timer_to_deactivate <= 0) {
			image_alpha -= 0.01
			if (image_alpha <= 0) {
				hide()
			}
		}
	} else {
		image_alpha += 0.05
		if (image_alpha >= 1) {
			show()
		}
	}
}