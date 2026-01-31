path = noone
path_started = false

switch (state) {
	case state_walk:
		change_state(state_idle)
		break;
	
	case state_go_get_resource:
		if (resource_target != noone) {
			change_state(state_get_resource)
		} else {
			change_state(state_idle)
		}
		break;
	
	case state_go_insert_gem:
		change_state(state_put_gem)
		break;
}