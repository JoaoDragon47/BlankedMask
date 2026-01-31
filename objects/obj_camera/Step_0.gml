if (global.pause) {exit}

if (target == noone) {
	if (instance_exists(obj_player)) {
		target = instance_nearest(x, y, obj_player)
	}
} else {
	if (instance_exists(obj_player)) {
		x = lerp(x, target.x, .08)
		y = lerp(y, target.y, .08)
	}
	
	if (zoom) {
		cam_width = lerp(cam_width, VIEW_WIDTH div (VIEW_SCALE * 2), 0.08)
		cam_height = lerp(cam_height, VIEW_HEIGHT div (VIEW_SCALE * 2), 0.08)
	} else {
		cam_width = lerp(cam_width, VIEW_WIDTH div VIEW_SCALE, 0.08)
		cam_height = lerp(cam_height, VIEW_HEIGHT div VIEW_SCALE, 0.08)
	}
	
	x = clamp(x, cam_width / 2, room_width - (cam_width / 2))
	y = clamp(y, cam_height / 2, room_height - (cam_height / 2))
	
	camera_set_view_pos(cam, x - (cam_width / 2), y - (cam_height/2))
}