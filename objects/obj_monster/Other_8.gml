path = noone
path_started = false

if (touch_player) {
	if (global.mask_mode == MODE_MASK_ON) {
		change_state(state_arm_spawn)
	}
}