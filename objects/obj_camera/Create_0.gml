target = noone
cam = -1
zoom = false

cam_width = VIEW_WIDTH div VIEW_SCALE
cam_height = VIEW_HEIGHT div VIEW_SCALE

window_set_size(cam_width * VIEW_SCALE, cam_height * VIEW_SCALE)
window_center()
surface_resize(application_surface, cam_width * VIEW_SCALE, cam_height * VIEW_SCALE)